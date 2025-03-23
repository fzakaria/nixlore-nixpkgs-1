From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.evernote: drop
Date: Sun, 23 Mar 2025 00:45:15 +0000
Message-ID: <392235.patch.9d77d960fd02@nixpkgs.nixlore.dev>
In-Reply-To: <392235@nixpkgs.nixlore.dev>
References: <392235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392235/commits/9d77d960fd02b565314d978efefa12d2ec2d3364
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intended for use with Python 2X, and the GitHub repository for
building the wheel has not seen an update in 7 years.
The repository referenced in Pypi's project description references a
Python3 compatible SDK, but the link 404s.

Should the link become active, then this project can be readded.
---
 .../python-modules/evernote/default.nix       | 28 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python-modules/evernote/default.nix

diff --git a/pkgs/development/python-modules/evernote/default.nix b/pkgs/development/python-modules/evernote/default.nix
deleted file mode 100644
index 9d9b9cc9ad02..000000000000
--- a/pkgs/development/python-modules/evernote/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  isPy27,
-  oauth2,
-}:
-
-buildPythonPackage rec {
-  pname = "evernote";
-  version = "1.25.3";
-  format = "setuptools";
-  disabled = !isPy27; # some dependencies do not work with py3
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "796847e0b7517e729041c5187fa1665c3f6fc0491cb4d71fb95a62c4f22e64eb";
-  };
-
-  propagatedBuildInputs = [ oauth2 ];
-
-  meta = with lib; {
-    description = "Evernote SDK for Python";
-    homepage = "https://dev.evernote.com";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hbunke ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3a7c989cd7ae..16fd0e297547 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -208,6 +208,7 @@ mapAliases ({
   et_xmlfile = et-xmlfile; # added 2023-10-16
   etebase-server = throw "pkgs.python3.etebase-server has been removed, use pkgs.etebase-server"; # added 2024-07-16
   ev3dev2 = python-ev3dev2; # added 2023-06-19
+  evernote = throw "evernote is intended for use with Python 2.X";
   eyeD3 = eyed3; # added 2024-01-03
   Fabric = fabric; # addedd 2023-02-19
   face_recognition = face-recognition; # added 2022-10-15
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a0d830ac66b..b0c49256ac2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4417,8 +4417,6 @@ self: super: with self; {
 
   events = callPackage ../development/python-modules/events { };
 
-  evernote = callPackage ../development/python-modules/evernote { };
-
   evohome-async = callPackage ../development/python-modules/evohome-async { };
 
   evolutionhttp = callPackage ../development/python-modules/evolutionhttp { };
