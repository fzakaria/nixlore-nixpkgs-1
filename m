From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: remove code for macOS < 11
Date: Thu, 21 Nov 2024 07:41:35 +0000
Message-ID: <357793.patch.146765d861b6@nixpkgs.nixlore.dev>
In-Reply-To: <357793@nixpkgs.nixlore.dev>
References: <357793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357793/commits/146765d861b66bc5b68527de6f391d92a0be3e69
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from:
https://github.com/NixOS/nixpkgs/commit/c7a0002b0b64c54ea0c28a7f75a3da263d0452b4
https://github.com/NixOS/nixpkgs/commit/dd0e17573be7d8da13b168045f3b60fa2b4b580d
---
 pkgs/tools/package-management/nix/common.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 62b8e2dbcf3a..5c913f681275 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -44,7 +44,6 @@ in
 , coreutils
 , curl
 , darwin
-, darwinMinVersionHook
 , docbook_xsl_ns
 , docbook5
 , editline
@@ -163,15 +162,6 @@ self = stdenv.mkDerivation {
     aws-sdk-cpp
   ] ++ lib.optional (atLeast218 && stdenv.hostPlatform.isDarwin) [
     darwin.apple_sdk.libs.sandbox
-  ] ++ lib.optional (atLeast224 && stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # Fix the following error with the default x86_64-darwin SDK:
-    #
-    #     error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer
-    #
-    # Despite the use of the 10.13 deployment target here, the aligned
-    # allocation function Clang uses with this setting actually works
-    # all the way back to 10.6.
-    (darwinMinVersionHook "10.13")
   ];
 
 
