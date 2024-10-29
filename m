From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/35] darwin.IOKitTools: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:25:53 +0000
Message-ID: <352129.patch.b937adc202be@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/b937adc202be021c546a7095d77a9eb9eb0f5dd4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/IOKitTools/package.nix      | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/package.nix b/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/package.nix
index 21426257fe35..7d3077b10e4e 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/IOKitTools/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
-  apple-sdk_11,
-  darwinMinVersionHook,
+  apple-sdk,
   mkAppleDerivation,
   ncurses,
   pkg-config,
@@ -9,8 +8,8 @@
 }:
 
 let
-  iokitUser = apple-sdk_11.sourceRelease "IOKitUser";
-  xnu = apple-sdk_11.sourceRelease "xnu";
+  iokitUser = apple-sdk.sourceRelease "IOKitUser";
+  xnu = apple-sdk.sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "IOKitTools-deps-private-headers";
@@ -52,9 +51,7 @@ mkAppleDerivation {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    apple-sdk_11
-    apple-sdk_11.privateFrameworksHook
-    (darwinMinVersionHook "11.0")
+    apple-sdk.privateFrameworksHook
     ncurses
   ];
 
