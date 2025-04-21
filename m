From: "Joseph Stahl" <1269177+josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gollama: 1.28.5 -> 1.33.0
Date: Mon, 21 Apr 2025 01:42:33 +0000
Message-ID: <400439.patch.dd75e3fb9c59@nixpkgs.nixlore.dev>
In-Reply-To: <400439@nixpkgs.nixlore.dev>
References: <400439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400439/commits/dd75e3fb9c59f31ccff8e8b6ba39f6f72851de64
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ldflags` changed from `ldFlags`, in line with `nixpkgs/pkgs/build-support/go/module.nix`.
Adds `nix-update-script` for updating the package.
`versionCheckHook` has been removed; it was not used because `doInstallCheck=false`.
Using `versionCheckHook` (or `testers.testVersion`) not possible, since `gollama` needs $HOME set
and returns a non-zero exit code if $HOME is not set or not writable.
---
 pkgs/by-name/go/gollama/package.nix | 25 +++++++------------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
index 6f34784912ca..6441a569cdd1 100644
--- a/pkgs/by-name/go/gollama/package.nix
+++ b/pkgs/by-name/go/gollama/package.nix
@@ -2,42 +2,31 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule rec {
   pname = "gollama";
-  version = "1.28.5";
+  version = "1.33.0";
 
   src = fetchFromGitHub {
     owner = "sammcj";
     repo = "gollama";
     tag = "v${version}";
-    hash = "sha256-7wCBflX34prZJl4HhZUU2a2qHxaBs1fMKHpwE0vX1GE=";
+    hash = "sha256-hgIOOBfE9t1/oUmFvmtHyuWaOgftzxCiT3xmEJ6d45I=";
   };
 
-  postPatch = ''
-    substituteInPlace main.go \
-      --replace-fail 'Version = "1.28.0"' 'Version = "${version}"'
-  '';
-
-  vendorHash = "sha256-Y5yg54em+vqoWXxS3JVQVPEM+fLXgoblmY+48WpxSCQ=";
+  vendorHash = "sha256-AE3uD9Si4Gm1W+jIvwg9kQFqqgJQLAh7eLPs8qtJAGI=";
 
   doCheck = false;
 
-  ldFlags = [
+  ldflags = [
     "-s"
     "-w"
+    "-X main.Version=${version}"
   ];
 
-  # FIXME: error when running `env -i gollama`:
-  # "Error initializing logging: $HOME is not defined"
-  doInstallCheck = false;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  versionCheckProgramArg = "-v";
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Go manage your Ollama models";
