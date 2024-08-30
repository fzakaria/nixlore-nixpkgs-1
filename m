From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mox3: remove
Date: Fri, 30 Aug 2024 21:24:40 +0000
Message-ID: <338475.patch.3a993a3de3b2@nixpkgs.nixlore.dev>
In-Reply-To: <338475@nixpkgs.nixlore.dev>
References: <338475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338475/commits/3a993a3de3b249dc51e05f691f36426fbfc31470
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Project no longer maintained since June 2020.
See https://opendev.org/openstack/mox3
---
 .../python-modules/mox3/default.nix           | 46 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mox3/default.nix

diff --git a/pkgs/development/python-modules/mox3/default.nix b/pkgs/development/python-modules/mox3/default.nix
deleted file mode 100644
index 1228529a0a6d..000000000000
--- a/pkgs/development/python-modules/mox3/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
-  pythonAtLeast,
-  subunit,
-  testrepository,
-  testtools,
-  six,
-  pbr,
-  fixtures,
-}:
-
-buildPythonPackage rec {
-  pname = "mox3";
-  version = "1.1.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.6" || pythonAtLeast "3.11";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "8a526b7b9b6341f541a9aef3e08c93fd84a5373fe89d4cc51dd571f085b2363c";
-  };
-
-  buildInputs = [
-    subunit
-    testrepository
-    testtools
-    six
-  ];
-  propagatedBuildInputs = [
-    pbr
-    fixtures
-  ];
-
-  # Disabling as several tests dependencies are missing:
-  # https://opendev.org/openstack/mox3/src/branch/master/test-requirements.txt
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Mock object framework for Python";
-    homepage = "https://docs.openstack.org/mox3/latest/";
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d210b6970090..c2a3904e0869 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -325,6 +325,7 @@ mapAliases ({
   mitmproxy-wireguard = throw "mitmproxy-wireguard has been removed because it was replaced by upstream with mitmproxy-rs"; # added 2023-11-06
   mkdocs-minify = mkdocs-minify-plugin; # added 2023-11-28
   mox = throw "mox was removed because it is unmaintained"; # added 2023-02-21
+  mox3 = throw "mox3 was removed because it is unmaintained"; # added 2024-08-30
   mrkd = throw "mrkd has been promoted to a top-level attribute name: `pkgs.mrkd`"; # added 2023-08-01
   multi_key_dict = multi-key-dict; # added 2023-11-05
   mutmut = throw "mutmut has been promoted to a top-level attribute name: `pkgs.mutmut`"; # added 2022-10-02
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4332f6d5adcc..d948ce9cbfcc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8068,8 +8068,6 @@ self: super: with self; {
 
   moviepy = callPackage ../development/python-modules/moviepy { };
 
-  mox3 = callPackage ../development/python-modules/mox3 { };
-
   mozart-api = callPackage ../development/python-modules/mozart-api { };
 
   mozilla-django-oidc = callPackage ../development/python-modules/mozilla-django-oidc { };
