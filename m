From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profanity: 0.14.0 -> 0.15.0
Date: Fri, 28 Mar 2025 07:42:13 +0000
Message-ID: <393916.patch.02e96534a603@nixpkgs.nixlore.dev>
In-Reply-To: <393916@nixpkgs.nixlore.dev>
References: <393916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393916/commits/02e96534a6039e6b28294d696c73bf091b71681f
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch to finalAttrs pattern
---
 .../instant-messengers/profanity/default.nix       | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index 5ea2ed6bc1b3..fa4ca8190625 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -37,15 +37,15 @@
   gtk3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "profanity";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "profanity-im";
     repo = "profanity";
-    rev = version;
-    hash = "sha256-u/mp+vtMj602LfrulA+nhLNH8K6sqKIOuPJzhZusVmE=";
+    rev = finalAttrs.version;
+    hash = "sha256-3TmnbTnL8SPSd3seThavOOJVELi8kWLSlZlAub24KZ4=";
   };
 
   patches = [
@@ -106,10 +106,6 @@ stdenv.mkDerivation rec {
     ++ lib.optionals pythonPluginSupport [ "--enable-python-plugins" ]
     ++ lib.optionals omemoSupport [ "--enable-omemo" ];
 
-  preAutoreconf = ''
-    mkdir m4
-  '';
-
   doCheck = true;
 
   LC_ALL = "en_US.utf8";
@@ -126,4 +122,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.devhell ];
     platforms = platforms.unix;
   };
-}
+})
