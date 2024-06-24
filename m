From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 01:34:19 +0000
Message-ID: <321521.r2134484969@nixpkgs.nixlore.dev>
In-Reply-To: <321521@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#pullrequestreview-2134484969
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks pretty good. I'd recommend two changes.

1. Split up your commit so the first one adds you as a maintainer and the second one adds the package.
2. Since this package is new, I'd recommend formatting your `package.nix` file with the official formatter, [nixfmt-rfc-style](https://search.nixos.org/packages?channel=unstable&show=nixfmt-rfc-style&from=0&size=50&sort=relevance&type=packages&query=nixfmt-rfc-style). You can get it quickly into your shell with `nix-shell -p nixfmt-rfc-style` and run `nixfmt <path to your package.nix>`. Here is diff when I run it locally.
```
$ git diff
diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
index 885a9e619ffc..1e378d044c2a 100644
--- a/pkgs/by-name/vm/vmctl/package.nix
+++ b/pkgs/by-name/vm/vmctl/package.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, bash, shellcheck, fetchFromGitHub}:
+{
+  lib,
+  stdenv,
+  bash,
+  shellcheck,
+  fetchFromGitHub,
+}:
 
 stdenv.mkDerivation {
   pname = "vmctl";
@@ -11,7 +17,10 @@ stdenv.mkDerivation {
     sha256 = "sha256-yDgaY2RJXBjWkMSQb4JaJzMGLFzowfOGixSRzzv2iIk=";
   };
 
-  nativeBuildInputs = [ bash shellcheck ];
+  nativeBuildInputs = [
+    bash
+    shellcheck
+  ];
 
   installPhase = ''
     mkdir -p $out/bin
@@ -27,6 +36,9 @@ stdenv.mkDerivation {
     homepage = "https://github.com/SamsungDS/vmctl";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ panky ];
-    platforms = [ "x86_64-linux" "aarch64-linux"];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 }
```
