From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] haskellPackages.hiedb: remove obsolete override
Date: Sat, 10 Feb 2024 17:15:13 +0000
Message-ID: <287823.patch.a8c5755f373b@nixpkgs.nixlore.dev>
In-Reply-To: <287823@nixpkgs.nixlore.dev>
References: <287823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287823/commits/a8c5755f373b5d182ad0555300fc7e5b91bae23c
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 19be69145ca3..e91371189687 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -126,13 +126,6 @@ self: super: {
   ### END HASKELL-LANGUAGE-SERVER SECTION ###
   ###########################################
 
-  hiedb = overrideCabal (drv: {
-    version = lib.warnIf (lib.versionAtLeast drv.version "0.5.0.0") "hiedb override is obsolete" "0.5.0.0";
-    sha256 = "0szydd6rs2wzir4w60ay7z5lhh8li5rm246w4y2mb068955yjan6";
-    revision = null;
-    editedCabalFile = null;
-  }) super.hiedb;
-
   # Test ldap server test/ldap.js is missing from sdist
   # https://github.com/supki/ldap-client/issues/18
   ldap-client-og = dontCheck super.ldap-client-og;
