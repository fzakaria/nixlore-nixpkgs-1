From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] hylafaxplus: use `finalAttrs` pattern
Date: Fri, 24 Jan 2025 15:20:14 +0000
Message-ID: <376418.patch.b1218ce254c8@nixpkgs.nixlore.dev>
In-Reply-To: <376418@nixpkgs.nixlore.dev>
References: <376418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376418/commits/b1218ce254c81316f384d5c95c49a00493e29999
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hylafaxplus/package.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/hy/hylafaxplus/package.nix b/pkgs/by-name/hy/hylafaxplus/package.nix
index c99f8977d867..9ed2ca47a780 100644
--- a/pkgs/by-name/hy/hylafaxplus/package.nix
+++ b/pkgs/by-name/hy/hylafaxplus/package.nix
@@ -32,10 +32,6 @@
 
 let
 
-  pname = "hylafaxplus";
-  version = "7.0.9";
-  hash = "sha512-3OJwM4vFC9pzPozPobFLiNNx/Qnkl8BpNNziRUpJNBDLBxjtg/eDm3GnprS2hpt7VUoV4PCsFvp1hxhNnhlUwQ==";
-
   configSite = replaceVars ./config.site {
     config_maxgid = lib.optionalString (maxgid != null) ''CONFIG_MAXGID=${builtins.toString maxgid}'';
     ghostscript_version = ghostscript.version;
@@ -66,11 +62,12 @@ let
 
 in
 
-stdenv.mkDerivation {
-  inherit pname version;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hylafaxplus";
+  version = "7.0.9";
   src = fetchurl {
-    url = "mirror://sourceforge/hylafax/hylafax-${version}.tar.gz";
-    inherit hash;
+    url = "mirror://sourceforge/hylafax/hylafax-${finalAttrs.version}.tar.gz";
+    hash = "sha512-3OJwM4vFC9pzPozPobFLiNNx/Qnkl8BpNNziRUpJNBDLBxjtg/eDm3GnprS2hpt7VUoV4PCsFvp1hxhNnhlUwQ==";
   };
   patches = [
     # adjust configure check to work with libtiff > 4.1
@@ -103,7 +100,7 @@ stdenv.mkDerivation {
   postInstall = ". ${postInstall}";
   postInstallCheck = ". ${./post-install-check.sh}";
   meta = {
-    changelog = "https://hylafax.sourceforge.io/news/${version}.php";
+    changelog = "https://hylafax.sourceforge.io/news/${finalAttrs.version}.php";
     description = "enterprise-class system for sending and receiving facsimiles";
     downloadPage = "https://hylafax.sourceforge.io/download.php";
     homepage = "https://hylafax.sourceforge.io";
@@ -127,4 +124,4 @@ stdenv.mkDerivation {
       and the server parts of HylaFAX+.
     '';
   };
-}
+})
