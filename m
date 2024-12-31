From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GNOME staging updates 2024-12-31
Date: Tue, 31 Dec 2024 20:54:25 +0000
Message-ID: <369753.r2526699801@nixpkgs.nixlore.dev>
In-Reply-To: <369753@nixpkgs.nixlore.dev>
References: <369753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369753#pullrequestreview-2526699801
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Ran `sysprof`
- [x] Reviewed upstream changelogs.
- [x] Successfully built each commit based on `nixos-unstable` with:

```patch
--- a/pkgs/development/tools/profiling/sysprof/capture.nix
+++ b/pkgs/development/tools/profiling/sysprof/capture.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  fetchurl,
   meson,
   ninja,
   sysprof,
@@ -8,8 +9,12 @@
 
 stdenv.mkDerivation {
   pname = "libsysprof-capture";
+  version = "47.0";
 
-  inherit (sysprof) src version;
+  src = fetchurl {
+    url = "mirror://gnome/sources/sysprof/47/sysprof-47.0.tar.xz";
+    hash = "sha256-dCTGKUNGYGVCiMBCSJmMNX0c6H7hVZ/UTfGYCZLvXfU=";
+  };
 
   nativeBuildInputs = [
     meson
```
