From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlink: use versionCheckHook
Date: Mon, 02 Dec 2024 13:18:04 +0000
Message-ID: <361080.patch.9de368ab8743@nixpkgs.nixlore.dev>
In-Reply-To: <361080@nixpkgs.nixlore.dev>
References: <361080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361080/commits/9de368ab8743e54d39412fd7d23678cee8a0920b
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlink/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wl/wlink/package.nix b/pkgs/by-name/wl/wlink/package.nix
index b09bc4c69fa8..5703b6c68f38 100644
--- a/pkgs/by-name/wl/wlink/package.nix
+++ b/pkgs/by-name/wl/wlink/package.nix
@@ -7,8 +7,7 @@
   libusb1,
   udev,
   nix-update-script,
-  testers,
-  wlink,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,11 +28,11 @@ rustPlatform.buildRustPackage rec {
     udev
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = wlink;
-    };
   };
 
   meta = {
