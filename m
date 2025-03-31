From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python312Packages.wsnsimpy: drop
Date: Mon, 31 Mar 2025 16:37:16 +0000
Message-ID: <394954.patch.765bf2854331@nixpkgs.nixlore.dev>
In-Reply-To: <394954@nixpkgs.nixlore.dev>
References: <394954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394954/commits/765bf28543316070ad4ff3c32712d6c2a0824553
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wsnsimpy/default.nix       | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/wsnsimpy/default.nix

diff --git a/pkgs/development/python-modules/wsnsimpy/default.nix b/pkgs/development/python-modules/wsnsimpy/default.nix
deleted file mode 100644
index 37b7b0f41e0a..000000000000
--- a/pkgs/development/python-modules/wsnsimpy/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  buildPythonPackage,
-  fetchPypi,
-  isPy27,
-  lib,
-  setuptools,
-  simpy,
-  tkinter,
-  # GUI-based visualization of the simulation is optional
-  enableVisualization ? true,
-}:
-
-buildPythonPackage rec {
-  pname = "wsnsimpy";
-  version = "0.2.5";
-  format = "setuptools";
-  disabled = isPy27;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1b7fdqwc2v9alfwf2fr0aqr8rf2pb5lpm4anpilmvrh2lhjar4i2";
-  };
-
-  propagatedBuildInputs = [
-    setuptools
-    simpy
-  ] ++ lib.optional enableVisualization tkinter;
-
-  # No test cases are included, thus unittest tries to run the examples, which
-  # fail because no DISPLAYs are available.
-  doCheck = false;
-
-  pythonImportsCheck = [ "wsnsimpy" ] ++ lib.optional enableVisualization "wsnsimpy.wsnsimpy_tk";
-
-  meta = with lib; {
-    description = "SimPy-based WSN Simulator";
-    homepage = "https://pypi.org/project/wsnsimpy/";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ dmrauh ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 478748b31ff4..44d4750324eb 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -769,6 +769,7 @@ mapAliases ({
   webhelpers = throw "webhelpers has been removed because it is unmaintained and upstream is gone"; # added 2024-07-27
   websocket_client = websocket-client; # added 2021-06-15
   word2vec = throw "word2vec has been removed because it is abandoned"; # added 2023-05-22
+  wsnsimpy = throw "wsnsimpy has been removed, it was unmaintained and no more compatible with Python 3.12"; # added 2025-04-01
   wxPython_4_0 = throw "wxPython_4_0 has been removed, use wxpython instead"; # added 2023-03-19
   wxPython_4_1 = throw "wxPython_4_1 has been removed, use wxpython instead"; # added 2023-03-19
   wxPython_4_2 = wxpython; # added 2024-01-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c30bcb888305..edf440be213a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18814,8 +18814,6 @@ self: super: with self; {
 
   wsme = callPackage ../development/python-modules/wsme { };
 
-  wsnsimpy = callPackage ../development/python-modules/wsnsimpy { };
-
   wsproto = callPackage ../development/python-modules/wsproto { };
 
   wtf-peewee = callPackage ../development/python-modules/wtf-peewee { };
