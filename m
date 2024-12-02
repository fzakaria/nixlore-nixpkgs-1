From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wchisp: use versionCheckHook
Date: Mon, 02 Dec 2024 13:15:52 +0000
Message-ID: <361079.patch.0f8f5cb2f2b9@nixpkgs.nixlore.dev>
In-Reply-To: <361079@nixpkgs.nixlore.dev>
References: <361079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361079/commits/0f8f5cb2f2b9809f1510b97af7880cd541d9506e
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wc/wchisp/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wc/wchisp/package.nix b/pkgs/by-name/wc/wchisp/package.nix
index 251d72a3f550..a11a3d43579d 100644
--- a/pkgs/by-name/wc/wchisp/package.nix
+++ b/pkgs/by-name/wc/wchisp/package.nix
@@ -6,8 +6,7 @@
   pkg-config,
   libusb1,
   nix-update-script,
-  testers,
-  wchisp,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,11 +26,11 @@ rustPlatform.buildRustPackage rec {
     libusb1
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = wchisp;
-    };
   };
 
   meta = {
