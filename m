From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.asf-search: relax tenacity
Date: Thu, 11 Apr 2024 17:54:14 +0000
Message-ID: <303415.patch.f475ccc012d7@nixpkgs.nixlore.dev>
In-Reply-To: <303415@nixpkgs.nixlore.dev>
References: <303415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303415/commits/f475ccc012d7650eb2716fc408d35d5623dea2d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/asf-search/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/asf-search/default.nix b/pkgs/development/python-modules/asf-search/default.nix
index 647b62bbea74..f4e06bb8af8d 100644
--- a/pkgs/development/python-modules/asf-search/default.nix
+++ b/pkgs/development/python-modules/asf-search/default.nix
@@ -9,11 +9,12 @@
   pytestCheckHook,
   python-dateutil,
   pythonOlder,
+  pythonRelaxDepsHook,
   pytz,
   remotezip,
-  requests,
   requests-mock,
-  setuptools,
+  requests,
+  setuptools-scm,
   shapely,
   tenacity,
 }:
@@ -32,7 +33,11 @@ buildPythonPackage rec {
     hash = "sha256-CD9Up4h23dplTt51zif+4ZdW0qczRUz2hCOwUOOlS24=";
   };
 
-  build-system = [ setuptools ];
+  pythonRelaxDeps = [ "tenacity" ];
+
+  build-system = [ setuptools-scm ];
+
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
 
   dependencies = [
     dateparser
