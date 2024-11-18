From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix: remove unused paranthese/nixVersions variable
Date: Mon, 18 Nov 2024 19:14:42 +0000
Message-ID: <357056.patch.b3d4323124a1@nixpkgs.nixlore.dev>
In-Reply-To: <357056@nixpkgs.nixlore.dev>
References: <357056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357056/commits/b3d4323124a1dcbc1e7c611940e5e6d990000449
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index c5bd16eb93c9..a4d233b2b128 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -70,7 +70,6 @@ in
 , mdbook-linkcheck
 , nlohmann_json
 , nixosTests
-, nixVersions
 , openssl
 , perl
 , python3
@@ -178,10 +177,9 @@ self = stdenv.mkDerivation {
     (darwinMinVersionHook "10.13")
   ];
 
-
   propagatedBuildInputs = [
     boehmgc
-  ] ++ lib.optionals (atLeast27) [
+  ] ++ lib.optionals atLeast27 [
     nlohmann_json
   ];
 
