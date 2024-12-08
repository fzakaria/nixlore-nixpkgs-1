From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unvanquished: fix fhsenv version
Date: Sun, 08 Dec 2024 11:19:39 +0000
Message-ID: <363176.patch.203dcb27bcc4@nixpkgs.nixlore.dev>
In-Reply-To: <363176@nixpkgs.nixlore.dev>
References: <363176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363176/commits/203dcb27bcc4a4f648ac88b740cdb8cc480908e0
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unvanquished/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unvanquished/package.nix b/pkgs/by-name/un/unvanquished/package.nix
index 764dd605a015..661fac24acca 100644
--- a/pkgs/by-name/un/unvanquished/package.nix
+++ b/pkgs/by-name/un/unvanquished/package.nix
@@ -45,7 +45,7 @@ let
 
   unvanquished-binary-deps = stdenv.mkDerivation rec {
     # DISCLAIMER: this is selected binary crap from the NaCl SDK
-    name = "unvanquished-binary-deps";
+    pname = "unvanquished-binary-deps";
     version = binary-deps-version;
 
     src = fetchzip {
@@ -95,7 +95,8 @@ let
   };
 
   fhsEnv = buildFHSEnv {
-    name = "unvanquished-fhs-wrapper";
+    pname = "unvanquished-fhs-wrapper";
+    inherit version;
 
     targetPkgs = pkgs: [ libstdcpp-preload-for-unvanquished-nacl ];
   };
