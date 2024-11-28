From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-rs: 0.7.1 -> 0.7.3
Date: Thu, 28 Nov 2024 18:23:13 +0000
Message-ID: <359917.patch.0fb5a2b45c4b@nixpkgs.nixlore.dev>
In-Reply-To: <359917@nixpkgs.nixlore.dev>
References: <359917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359917/commits/0fb5a2b45c4b09f586dd62e46b6b99dab7b9fdf0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-rs/package.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index b9900f4a081c..cfec62f8a8c7 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -7,18 +7,18 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "clash-rs";
-  version = "0.7.1";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "Watfaq";
     repo = "clash-rs";
     rev = "refs/tags/v${version}";
-    hash = "sha256-H76ErJQ+qKC3mt3IzNCPldAwlj7NnYUcLzUuOYykxnE=";
+    hash = "sha256-SJ3NhLiDA0iRgq9pKB/CeltPE2ewbY+z1NBQriebNi0=";
   };
 
   useFetchCargoVendor = true;
 
-  cargoHash = "sha256-yU5ioAuCJRuYKNOdd381W07Ua+c2me+wHFOMukTVVqM=";
+  cargoHash = "sha256-XZd3dah6c0jg5en/7fHAXz8iSb7AMJPvPZViXHTdEbw=";
 
   env = {
     PROTOC = "${protobuf}/bin/protoc";
@@ -26,26 +26,28 @@ rustPlatform.buildRustPackage rec {
     RUSTC_BOOTSTRAP = 1;
   };
 
-  doInstallCheck = true;
-
-  dontCargoCheck = true; # test failed
-
-  versionCheckProgramArg = "--version";
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
   buildFeatures = [
     "shadowsocks"
     "tuic"
     "onion"
   ];
 
+  doCheck = false; # test failed
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "--version";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   meta = {
     description = "Custom protocol, rule based network proxy software";
     homepage = "https://github.com/Watfaq/clash-rs";
     mainProgram = "clash-rs";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ aucub ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
