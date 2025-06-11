From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.geojson-pydantic: use finalAttrs
Date: Wed, 11 Jun 2025 16:14:59 +0000
Message-ID: <415886.patch.f65f486b13d0@nixpkgs.nixlore.dev>
In-Reply-To: <415886@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886/commits/f65f486b13d039a550f0819aac51aad726bdb36c
X-GitHub-Login: deej-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geojson-pydantic/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/geojson-pydantic/default.nix b/pkgs/development/python-modules/geojson-pydantic/default.nix
index 84d2c4b80565..c918d0edad13 100644
--- a/pkgs/development/python-modules/geojson-pydantic/default.nix
+++ b/pkgs/development/python-modules/geojson-pydantic/default.nix
@@ -8,7 +8,7 @@
   shapely,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "geojson-pydantic";
   version = "2.1.1";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "developmentseed";
     repo = "geojson-pydantic";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-XIhlZhHcBSIPGd+fFCA3CDnEoqoYvbEVmb+VFG22m5Q=";
   };
 
@@ -31,11 +31,11 @@ buildPythonPackage rec {
   checkInputs = [ shapely ];
 
   meta = {
-    changelog = "https://github.com/developmentseed/geojson-pydantic/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/developmentseed/geojson-pydantic/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Suite of Pydantic models matching the GeoJSON specification RFC 7946";
     homepage = "https://github.com/developmentseed/geojson-pydantic";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ deej-io ];
     teams = [ lib.teams.geospatial ];
   };
-}
+})
