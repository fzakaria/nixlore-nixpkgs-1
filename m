From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] darwin: prepare for adding stub packages
Date: Thu, 10 Oct 2024 22:37:27 +0000
Message-ID: <347814.patch.17aeace4d9a6@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/17aeace4d9a6632fcf0092ff95d7fcb9ab1b1507
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/darwin-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index b5fb2e0566b8..97a3036062e9 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -93,9 +93,12 @@ makeScopeWithSplicing' {
         else appleSourcePackages
     ) Security;
   };
+
+  stubs = lib.genAttrs [
+  ] (mkStub apple_sdk.version);
 in
 
-impure-cmds // appleSourcePackages // chooseLibs // {
+impure-cmds // appleSourcePackages // chooseLibs // stubs // {
 
   inherit apple_sdk apple_sdk_10_12 apple_sdk_11_0 apple_sdk_12_3;
 
