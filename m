From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.aiolivisi: drop
Date: Thu, 09 Jan 2025 11:48:46 +0000
Message-ID: <372347.patch.0ecf2a6b3518@nixpkgs.nixlore.dev>
In-Reply-To: <372347@nixpkgs.nixlore.dev>
References: <372347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372347/commits/0ecf2a6b3518d443060791eba377087604e4c803
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiolivisi/default.nix      | 48 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiolivisi/default.nix

diff --git a/pkgs/development/python-modules/aiolivisi/default.nix b/pkgs/development/python-modules/aiolivisi/default.nix
deleted file mode 100644
index 4f7e703b3d59..000000000000
--- a/pkgs/development/python-modules/aiolivisi/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchPypi,
-  pydantic,
-  pythonOlder,
-  websockets,
-}:
-
-buildPythonPackage rec {
-  pname = "aiolivisi";
-  version = "0.0.19";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-eT/sqLykd4gQVt972646mH+QArf7p/XQH53/UtsuKRs=";
-  };
-
-  postPatch = ''
-    # https://github.com/StefanIacobLivisi/aiolivisi/pull/3
-    substituteInPlace setup.py \
-      --replace 'REQUIREMENTS = list(val.strip() for val in open("requirements.txt"))' "" \
-      --replace "REQUIREMENTS," "[],"
-  '';
-
-  propagatedBuildInputs = [
-    aiohttp
-    pydantic
-    websockets
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "aiolivisi" ];
-
-  meta = with lib; {
-    description = "Module to communicate with LIVISI Smart Home Controller";
-    homepage = "https://github.com/StefanIacobLivisi/aiolivisi";
-    changelog = "https://github.com/StefanIacobLivisi/aiolivisi/releases/tag/${version}";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3e32d5aea390..136b433d9691 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -44,6 +44,7 @@ mapAliases ({
   aiomysensors = throw "aiomysensors has been removed, as it was packaged for Home Assistant, which migrated to pymysensors."; # Added 2024-07-07
   aioh2 = throw "aioh2 has been removed because it is abandoned and broken."; # Added 2022-03-30
   aiolip = throw "aiolip has been removed because the upstream repository was archived in 2021"; # Added 2024-10-04
+  aiolivisi = throw "aiolivisi was removed because Home Assistant switched to livisi"; # added 2025-01-09
   aionotify = throw "aionotify has been removed because is unmaintained and incompatible with python3.11."; # Added 2023-10-27
   aiosenseme = throw "aiosenseme has been removed, because it does no longer work with the latest firmware and has become unmaintained"; # Added 2023-07-05
   aioquic-mitmproxy = throw "aioquic-mitmproxy has been removed because mitmproxy no longer uses it"; # Added 2024-01-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8887171941a0..a8d223b8bba3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -325,8 +325,6 @@ self: super: with self; {
 
   aiolimiter = callPackage ../development/python-modules/aiolimiter { };
 
-  aiolivisi = callPackage ../development/python-modules/aiolivisi { };
-
   aiolyric = callPackage ../development/python-modules/aiolyric { };
 
   aiomcache = callPackage ../development/python-modules/aiomcache { };
