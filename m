From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sat, 07 Sep 2024 20:23:27 +0000
Message-ID: <331150.c2336430346@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2336430346
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @corngood #339953 being merged should mean I can drop the `--no-build` stuff?
>
> I can add patches from [AvaloniaUI/Avalonia#16835](https://github.com/AvaloniaUI/Avalonia/pull/16835) to [`fetch-nupkg/overrides.nix`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix?rgh-link-date=2024-09-07T15%3A58%3A50Z) instead, right?

I tried dropping the `--no-build` commit and instead adding the avalonia patch, but this still produced the same `No precompiled XAML found for NexusMods.App.App` runtime error we had before.

The current implementation, using `--no-build` works, however I'd prefer to use the patch from https://github.com/AvaloniaUI/Avalonia/pull/16835 which is _supposed_ to allow us to use `--no-build`...

Tested changes

I rebased, dropping c53bedb479086769c1b12fd2c79563999bf0677a and then made the following commit:

(This is also available at my [`nexus-0.6.0-avalonia-patch` branch](https://github.com/NixOS/nixpkgs/compare/master...MattSturgeon:nexus-0.5.3:nexus-0.6.0-avalonia-patch))
```patch
From c63e78ff59241fed90aa4374b216d89390841919 Mon Sep 17 00:00:00 2001
From: Matt Sturgeon <matt@sturgeon.me.uk>
Date: Sat, 7 Sep 2024 19:39:01 +0100
Subject: [PATCH] dotnetCorePackages.fetchNupkg: override avalonia to include
 upstream fix

Backport https://github.com/AvaloniaUI/Avalonia/pull/16835 to versions
11.1.0 through 11.2.0-beta1
---
 .../dotnet/fetch-nupkg/overrides.nix          | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index f4bc1976e0eb..ea1ad8af4081 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -1,6 +1,8 @@
 {
   autoPatchelfHook,
   dotnetCorePackages,
+  dos2unix,
+  fetchpatch,
   fontconfig,
   lib,
   libICE,
@@ -17,6 +19,48 @@
   #     buildInputs = old.buildInputs or [ ] ++ [ hello ];
   #   });
 
+  "Avalonia" =
+    package:
+    package.overrideAttrs (
+      old:
+      let
+        inherit (old) version;
+      in
+      # Versions between 11.1.0 and 11.2.0-beta1 (inclusive) need #16835
+      lib.optionalAttrs
+        (
+          builtins.compareVersions version "11.1.0" >= 0
+          && (lib.versionOlder version "11.2.0" || version == "11.2.0-beta1")
+        )
+        {
+          patches = [
+            (fetchpatch {
+              url = "https://github.com/AvaloniaUI/Avalonia/pull/16835.patch";
+              hash = "sha256-gJkCOHbfsydlgjavTgVNhOSUVQ79TEr6h4ETunAZWuw=";
+            })
+          ];
+
+          patchFlags = [
+            "--ignore-whitespace"
+            "--strip=3"
+          ];
+
+          prePatch = ''
+            cd build
+            dos2unix AvaloniaBuildTasks.targets
+          '';
+
+          postPatch = ''
+            unix2dos AvaloniaBuildTasks.targets
+            cd ..
+          '';
+
+          nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [
+            dos2unix
+          ];
+        }
+    );
+
   "Avalonia.X11" =
     package:
     package.overrideAttrs (
-- 
2.46.0

```
The avalonia patch is applied correctly, however it doesn't seem to help.

One thing I noted, is that the patch targets `packages/Avalonia/AvaloniaBuildTasks.targets`, however that file is unpacked at `build/` and `buildTransitive/`.

I tested this by adding `ls **/AvaloniaBuildTasks.targets && exit 1` to `prePatch`, which prints:
```
error: builder for '/nix/store/w1c03kcpcc81030flva241rm2rnagjkd-Avalonia-11.1.3.drv' failed with exit code 1;
       last 3 log lines:
       > Running phase: unpackPhase
       > Running phase: patchPhase
       > build/AvaloniaBuildTasks.targets  buildTransitive/AvaloniaBuildTasks.targets
       For full logs, run 'nix log /nix/store/w1c03kcpcc81030flva241rm2rnagjkd-Avalonia-11.1.3.drv'.
error: 1 dependencies of derivation '/nix/store/qhyjw8ydvs8fm4a3zpmpmjy2rxk509k8-nexusmods-app-0.6.0.drv' failed to build
```
