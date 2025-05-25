From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.bunch: drop
Date: Sun, 25 May 2025 17:18:39 +0000
Message-ID: <410862.patch.3153fa49db2f@nixpkgs.nixlore.dev>
In-Reply-To: <410862@nixpkgs.nixlore.dev>
References: <410862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410862/commits/3153fa49db2ffdf78752359cc244d9c3b682c8b3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bunch/default.nix          | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bunch/default.nix

diff --git a/pkgs/development/python-modules/bunch/default.nix b/pkgs/development/python-modules/bunch/default.nix
deleted file mode 100644
index 84fb157a8659..000000000000
--- a/pkgs/development/python-modules/bunch/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pythonOlder,
-}:
-
-buildPythonPackage {
-  pname = "bunch";
-  version = "unstable-2017-11-21";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  # Use a fork as upstream is dead
-  src = fetchFromGitHub {
-    owner = "olivecoder";
-    repo = "bunch";
-    rev = "71ac9d5c712becd4c502ab3099203731a0f1122e";
-    hash = "sha256-XOgzJkcIqkAJFsKAyt2jSEIxcc0h2gFC15xy5kAs+7s=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "rU" "r"
-  '';
-
-  # No real tests available
-  doCheck = false;
-
-  pythonImportsCheck = [ "bunch" ];
-
-  meta = with lib; {
-    description = "Python dictionary that provides attribute-style access";
-    homepage = "https://github.com/dsc/bunch";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7cd7e7c6dd88..5622870cdbec 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -126,6 +126,7 @@ mapAliases ({
   buildbot-plugins = throw "use pkgs.buildbot-plugins instead"; # added 2022-04-07
   buildbot-worker = throw "use pkgs.buildbot-worker instead"; # added 2022-04-07
   buildbot-pkg = throw "buildbot-pkg has been removed, it's only internally used in buildbot"; # added 2022-04-07
+  bunch = throw "bunch has been removed as it is unmaintained since inception"; # added 2025-05-31
   btsmarthub_devicelist = btsmarthub-devicelist; # added 2024-01-03
   bt_proximity = bt-proximity; # added 2021-07-02
   BTrees = btrees; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c6ddce26ff2..ff2f0217f5eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2137,8 +2137,6 @@ self: super: with self; {
 
   bumps = callPackage ../development/python-modules/bumps { };
 
-  bunch = callPackage ../development/python-modules/bunch { };
-
   bundlewrap = callPackage ../development/python-modules/bundlewrap { };
 
   bundlewrap-keepass = callPackage ../development/python-modules/bundlewrap-keepass { };
