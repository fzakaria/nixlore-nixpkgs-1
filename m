From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.hkdf: drop
Date: Mon, 29 Jul 2024 04:33:36 +0000
Message-ID: <330769.patch.7b53c1c4ccd9@nixpkgs.nixlore.dev>
In-Reply-To: <330769@nixpkgs.nixlore.dev>
References: <330769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330769/commits/7b53c1c4ccd91ea7ce292ea12efd43ed6917f99b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hkdf/default.nix           | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/hkdf/default.nix

diff --git a/pkgs/development/python-modules/hkdf/default.nix b/pkgs/development/python-modules/hkdf/default.nix
deleted file mode 100644
index f04e486fd73c..000000000000
--- a/pkgs/development/python-modules/hkdf/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  nose,
-  setuptools,
-}:
-
-buildPythonPackage {
-  pname = "hkdf";
-  version = "0.0.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "casebeer";
-    repo = "python-hkdf";
-    rev = "cc3c9dbf0a271b27a7ac5cd04cc1485bbc3b4307";
-    hash = "sha256-i3vJzUI7dpZbgZkz7Agd5RAeWisNWftdk/mkJBZkkLg=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonImportsCheck = [ "hkdf" ];
-
-  nativeCheckInputs = [ nose ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    nosetests
-
-    runHook postCheck
-  '';
-
-  meta = with lib; {
-    description = "HMAC-based Extract-and-Expand Key Derivation Function (HKDF)";
-    homepage = "https://github.com/casebeer/python-hkdf";
-    license = licenses.bsd2;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1898c65622b1..d590c94b5cdf 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -258,6 +258,7 @@ mapAliases ({
   hcs_utils = hcs-utils; # added 2024-01-06
   hdlparse = throw "hdlparse has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-01-18
   hglib = python-hglib; # added 2023-10-13
+  hkdf = throw "hkdf has been removed, as it is no longer maintained upstream."; # added 2024-10-04
   homeassistant-bring-api = bring-api; # added 2024-04-11
   homeassistant-pyozw = throw "homeassistant-pyozw has been removed, as it was packaged for home-assistant which has removed it as a dependency."; # added 2024-01-05
   htmllaundry = throw "htmllaundry has been removed because it is abandoned"; # added 2024-06-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 247dae388924..8ef48f81ed57 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5714,8 +5714,6 @@ self: super: with self; {
 
   hkavr = callPackage ../development/python-modules/hkavr { };
 
-  hkdf = callPackage ../development/python-modules/hkdf { };
-
   hledger-utils = callPackage ../development/python-modules/hledger-utils { };
 
   hlk-sw16 = callPackage ../development/python-modules/hlk-sw16 { };
