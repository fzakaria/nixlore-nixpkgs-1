From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] hello: use also versionCheckHook
Date: Sun, 16 Jun 2024 14:22:15 +0000
Message-ID: <320266.patch.42a85f473529@nixpkgs.nixlore.dev>
In-Reply-To: <320266@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266/commits/42a85f473529f2fd7bd6af41b1272c7b0feacbd9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index ca585ce03bed..7b8db4c7c3c2 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -4,6 +4,7 @@
 , fetchurl
 , nixos
 , testers
+, versionCheckHook
 , hello
 }:
 
@@ -19,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
 
   # Give hello some install checks for testing purpose.
   postInstallCheck = ''
