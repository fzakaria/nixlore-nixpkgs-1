From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.modestmaps: drop
Date: Sun, 23 Mar 2025 00:45:16 +0000
Message-ID: <392235.patch.e3b683229306@nixpkgs.nixlore.dev>
In-Reply-To: <392235@nixpkgs.nixlore.dev>
References: <392235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392235/commits/e3b683229306d3da00faa5ae63a99758963a4e5d
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

modestmaps was never enabled for anything except Python27. As of 1.4.7,
Python3 support has been added, but I doubt any there is any active
interest in this package currently. It may be readded should interest
renew itself.
---
 .../python-modules/modestmaps/default.nix     | 27 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 29 deletions(-)
 delete mode 100644 pkgs/development/python-modules/modestmaps/default.nix

diff --git a/pkgs/development/python-modules/modestmaps/default.nix b/pkgs/development/python-modules/modestmaps/default.nix
deleted file mode 100644
index 24c4ef2b0bcd..000000000000
--- a/pkgs/development/python-modules/modestmaps/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pillow,
-  isPy27,
-}:
-
-buildPythonPackage rec {
-  pname = "modestmaps";
-  version = "1.4.7";
-  disabled = !isPy27;
-
-  src = fetchPypi {
-    pname = "ModestMaps";
-    inherit version;
-    sha256 = "698442a170f02923f8ea55f18526b56c17178162e44304f896a8a5fd65ab4457";
-  };
-
-  propagatedBuildInputs = [ pillow ];
-
-  meta = with lib; {
-    description = "Library for building interactive maps";
-    homepage = "http://modestmaps.com";
-    license = licenses.bsd3;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 16fd0e297547..24b863a2a611 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -390,6 +390,7 @@ mapAliases ({
   mitmproxy-wireguard = throw "mitmproxy-wireguard has been removed because it was replaced by upstream with mitmproxy-rs"; # added 2023-11-06
   mkdocs-awesome-pages-plugin = mkdocs-awesome-nav; # added 2025-03-10
   mkdocs-minify = mkdocs-minify-plugin; # added 2023-11-28
+  modestmaps = throw "modestmaps is unmaintained and was never enabled for anything except Python27"; # Added 2025-03-23
   mox = throw "mox was removed because it is unmaintained"; # added 2023-02-21
   mox3 = throw "mox3 was removed because it is unmaintained"; # added 2024-08-30
   mrkd = throw "mrkd has been promoted to a top-level attribute name: `pkgs.mrkd`"; # added 2023-08-01
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0c49256ac2a..6b5796e83ff9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8632,8 +8632,6 @@ self: super: with self; {
 
   moderngl-window = callPackage ../development/python-modules/moderngl-window { };
 
-  modestmaps = callPackage ../development/python-modules/modestmaps { };
-
   mohawk = callPackage ../development/python-modules/mohawk { };
 
   molbar = callPackage ../development/python-modules/molbar { };
