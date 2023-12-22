From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gams: Only check license on drvPath/outPath
Date: Fri, 22 Dec 2023 19:44:46 +0000
Message-ID: <276120.patch.4dafad363b02@nixpkgs.nixlore.dev>
In-Reply-To: <276120@nixpkgs.nixlore.dev>
References: <276120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276120/commits/4dafad363b02bd5739a8d9889be3b6867beb087c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the top-level attribute itself evaluate, allowing querying of metadata and
co.
---
 pkgs/tools/misc/gams/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/gams/default.nix b/pkgs/tools/misc/gams/default.nix
index be71618aae20..961fbc12fb3e 100644
--- a/pkgs/tools/misc/gams/default.nix
+++ b/pkgs/tools/misc/gams/default.nix
@@ -1,8 +1,10 @@
 { lib, stdenv, fetchurl, unzip, file, licenseFile ? null, optgamsFile ? null}:
 
-assert licenseFile != null;
-
-stdenv.mkDerivation rec {
+# This will check the license only when evaluating drvPath or outPath
+lib.extendDerivation (
+  assert licenseFile != null; true
+) {}
+(stdenv.mkDerivation rec {
   version = "25.0.2";
   pname = "gams";
   src = fetchurl {
@@ -48,5 +50,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.Scriptkiddi ];
     platforms = platforms.linux;
   };
-}
-
+})
