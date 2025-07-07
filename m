From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pphack: add versionCheckHook
Date: Mon, 07 Jul 2025 22:42:48 +0000
Message-ID: <423329.patch.aab4b8a85e3d@nixpkgs.nixlore.dev>
In-Reply-To: <423329@nixpkgs.nixlore.dev>
References: <423329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423329/commits/aab4b8a85e3d2a776ed661e9a66e5ddbe8462b81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/pphack/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pp/pphack/package.nix b/pkgs/by-name/pp/pphack/package.nix
index 82ea5c824af4..94a54d7ab23c 100644
--- a/pkgs/by-name/pp/pphack/package.nix
+++ b/pkgs/by-name/pp/pphack/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -17,11 +18,15 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-smJp3GDo1KOrEjEJnxtyrlHmb/L70QqhDWjCZ4U1qJs=";
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   ldflags = [
     "-s"
     "-w"
   ];
 
+  doInstallCheck = true;
+
   meta = {
     description = "Client-Side Prototype Pollution Scanner";
     homepage = "https://github.com/edoardottt/pphack";
