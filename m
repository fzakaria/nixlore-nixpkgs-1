From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.autologging: remove
Date: Mon, 12 Aug 2024 20:49:33 +0000
Message-ID: <334234.patch.4082f58a0f67@nixpkgs.nixlore.dev>
In-Reply-To: <334234@nixpkgs.nixlore.dev>
References: <334234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334234/commits/4082f58a0f675e0962f97ff87f5e970dfc68aee6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autologging is removed because it is no longer maintained and broken
on recent Python releases
---
 .../python-modules/autologging/default.nix    | 24 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 26 deletions(-)
 delete mode 100644 pkgs/development/python-modules/autologging/default.nix

diff --git a/pkgs/development/python-modules/autologging/default.nix b/pkgs/development/python-modules/autologging/default.nix
deleted file mode 100644
index 4d58b3d8ab53..000000000000
--- a/pkgs/development/python-modules/autologging/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "autologging";
-  version = "1.3.2";
-
-  src = fetchPypi {
-    pname = "Autologging";
-    inherit version;
-    sha256 = "117659584d8aab8cf62046f682f8e57b54d958b8571c737fa8bf15c32937fbb6";
-    extension = "zip";
-  };
-
-  meta = with lib; {
-    homepage = "https://ninthtest.info/python-autologging/";
-    description = "Easier logging and tracing for Python classes";
-    license = licenses.mit;
-    maintainers = with maintainers; [ twey ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index cca1a0faa604..00c8d47a7667 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -60,6 +60,7 @@ mapAliases ({
   asyncio-nats-client = nats-py; # added 2022-02-08
   atsim_potentials = atsim-potentials; # added 2023-10-08
   awkward0 = throw "awkward0 has been removed, use awkward instead"; # added 2022-12-13
+  autologging = throw "autologging was removed because it is no longer maintained and broken"; # added 2024-08-12
   Babel = babel; # added 2022-05-06
   backports_csv = throw "backports_csv has been removed, since we no longer need to backport to python2"; # added 2023-07-28
   backports_functools_lru_cache = throw "backports_functools_lru_cache has been removed, since we no longer need to backport to python3.2"; # added 2023-07-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d28a3dcb4c18..12e14c1006e5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1013,8 +1013,6 @@ self: super: with self; {
 
   autoit-ripper = callPackage ../development/python-modules/autoit-ripper { };
 
-  autologging = callPackage ../development/python-modules/autologging { };
-
   automat = callPackage ../development/python-modules/automat { };
 
   automate-home = callPackage ../development/python-modules/automate-home { };
