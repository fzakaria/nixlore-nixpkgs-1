From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/53] python3Packages.pyezviz: remove
Date: Wed, 11 Jun 2025 19:39:43 +0000
Message-ID: <415930.patch.858d781d0c34@nixpkgs.nixlore.dev>
In-Reply-To: <415930@nixpkgs.nixlore.dev>
References: <415930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415930/commits/858d781d0c34709a7ab53ccc70dd519ad873baa6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been deprecated and replaced by pyezvizapi.
---
 .../python-modules/pyezviz/default.nix        | 54 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyezviz/default.nix

diff --git a/pkgs/development/python-modules/pyezviz/default.nix b/pkgs/development/python-modules/pyezviz/default.nix
deleted file mode 100644
index 3e8bf9bb3274..000000000000
--- a/pkgs/development/python-modules/pyezviz/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  paho-mqtt,
-  pandas,
-  pycryptodome,
-  pythonOlder,
-  requests,
-  setuptools,
-  xmltodict,
-}:
-
-buildPythonPackage rec {
-  pname = "pyezviz";
-  version = "0.2.2.4a";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "baqs";
-    repo = "pyEzviz";
-    tag = version;
-    hash = "sha256-OgDplQ6TrK2CZbNgJpoYC8TkK1sG73HdpUyHE+2ZTLk=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    paho-mqtt
-    pandas
-    pycryptodome
-    requests
-    xmltodict
-  ];
-
-  # Project has no tests. test_cam_rtsp.py is more a sample for using the module
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyezviz" ];
-
-  # renamed to pyezvizapi
-  passthru.skipBulkUpdate = true;
-
-  meta = with lib; {
-    description = "Python interface for for Ezviz cameras";
-    homepage = "https://github.com/baqs/pyEzviz/";
-    changelog = "https://github.com/BaQs/pyEzviz/releases/tag/${version}";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
-    mainProgram = "pyezviz";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f81fd21c3f8a..319cc15922b9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -535,6 +535,7 @@ mapAliases ({
   pydns = py3dns; # added 2024-10-25
   pydrive = throw "pydrive is broken and deprecated and has been replaced with pydrive2."; # added 2022-06-01
   pyephember = throw "pyephember was removed because Home Assistant switched to pyephember2"; # added 2025-05-07
+  pyezviz = throw "pyeziz has been removed in favor of pyevizapi, where development continues"; # added 2025-06-11
   pyjet = throw "pyjet is deprecated, use fastjet instead"; # added 2023-05-10
   pygame_sdl2 = pygame-sdl2; # added 2024-01-07
   pygogo = throw "pygogo has been removed, since it is abandoned and had no maintainer"; # added 2024-07-27
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b9564f245e1..4ee283b41fc4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12513,8 +12513,6 @@ self: super: with self; {
 
   pyexploitdb = callPackage ../development/python-modules/pyexploitdb { };
 
-  pyezviz = callPackage ../development/python-modules/pyezviz { };
-
   pyezvizapi = callPackage ../development/python-modules/pyezvizapi { };
 
   pyface = callPackage ../development/python-modules/pyface { };
