From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] apacheHttpdPackages.mod_perl: 2.0.12 -> 2.0.13
Date: Thu, 21 Mar 2024 21:49:45 +0000
Message-ID: <297846.patch.08ed5d80d1e8@nixpkgs.nixlore.dev>
In-Reply-To: <297846@nixpkgs.nixlore.dev>
References: <297846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297846/commits/08ed5d80d1e8784745415ac368e5323ccde4612d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://svn.apache.org/repos/asf/perl/modperl/tags/2_0_13/Changes
---
 pkgs/servers/http/apache-modules/mod_perl/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_perl/default.nix b/pkgs/servers/http/apache-modules/mod_perl/default.nix
index 002cfef2505f..c0a9e11a6ce5 100644
--- a/pkgs/servers/http/apache-modules/mod_perl/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_perl/default.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mod_perl";
-  version = "2.0.12";
+  version = "2.0.13";
 
   src = fetchurl {
     url = "mirror://apache/perl/${pname}-${version}.tar.gz";
-    sha256 = "sha256-9bghtZsP3JZw5G7Q/PMtiRHyUSYYmotowWUvkiHu4mk=";
+    sha256 = "sha256-reO+McRHuESIaf7N/KziWNbVh7jGx3PF8ic19w2C1to=";
   };
 
   buildInputs = [
@@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
     tests = nixosTests.mod_perl;
   };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Integration of perl with the Apache2 web server";
     homepage = "https://perl.apache.org/download/index.html";
