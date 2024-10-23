From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gbulb: drop
Date: Wed, 23 Oct 2024 05:49:13 +0000
Message-ID: <350642.patch.088fe2127a52@nixpkgs.nixlore.dev>
In-Reply-To: <350642@nixpkgs.nixlore.dev>
References: <350642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350642/commits/088fe2127a5274d536f06e1150fcc3719b41f821
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecated upstream as of 2024-09-13:
https://github.com/beeware/gbulb#this-project-has-been-archived

The last in-tree usage appears to have been removed in #343467

Part of #346385
---
 .../manual/release-notes/rl-2411.section.md   |  3 ++
 .../python-modules/gbulb/default.nix          | 54 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 4 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/gbulb/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index a31d9898d74d..a1307b93106b 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -525,6 +525,9 @@
 
 - The `lsh` package and the `services.lshd` module have been removed as they had no maintainer in Nixpkgs and hadn’t seen an upstream release in over a decade. It is recommended to migrate to `openssh` and `services.openssh`.
 
+- `python3Packages.gbulb` was removed because it [was deprecated upstream](https://github.com/beeware/gbulb#this-project-has-been-archived)
+  in favor of the native support included with  `python3Packages.pygobject3` versions 3.5.0 and higher.
+
 - `ceph` has been upgraded to v19. See the [Ceph "squid" release notes](https://docs.ceph.com/en/latest/releases/squid/#v19-2-0-squid) for details and recommended upgrade procedure.
 
 - `services.frr` has been refactored to use upstream service scripts. The per-daemon configurations
diff --git a/pkgs/development/python-modules/gbulb/default.nix b/pkgs/development/python-modules/gbulb/default.nix
deleted file mode 100644
index 7dd4d3a2c126..000000000000
--- a/pkgs/development/python-modules/gbulb/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools-scm,
-  pygobject3,
-  pytestCheckHook,
-  gtk3,
-  gobject-introspection,
-}:
-
-buildPythonPackage rec {
-  pname = "gbulb";
-  version = "0.6.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "beeware";
-    repo = "gbulb";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-03Ott+V3Y4+Y72Llsug5coqG3C+pjAdLkPYbaY/6Uow=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "==" ">="
-  '';
-
-  build-system = [ setuptools-scm ];
-
-  dependencies = [ pygobject3 ];
-
-  buildInputs = [ gtk3 ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    gobject-introspection
-  ];
-
-  disabledTests = [
-    "test_glib_events.TestBaseGLibEventLoop" # Somtimes fail due to imprecise timing
-  ];
-
-  pythonImportsCheck = [ "gbulb" ];
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "GLib implementation of PEP 3156";
-    homepage = "https://github.com/beeware/gbulb";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ marius851000 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d590c94b5cdf..1fd21ce2a5af 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -228,6 +228,7 @@ mapAliases ({
   fritzprofiles = throw "fritzprofiles was removed from nixpkgs, because it was removed as dependency of home-assistant for which it was pacakged."; # added 2024-01-05
   garages-amsterdam = throw "garages-amsterdam has been renamed odp-amsterdam."; # added 2023-01-04
   garminconnect-ha = garminconnect; # added 2022-02-05
+  gbulb = throw "gbulb has been removed because it was deprecated in favor of the native support included with  python3Packages.pygobject3 versions 3.5.0 and higher (https://github.com/beeware/gbulb#this-project-has-been-archived)"; # Added 2024-10-22
   gcs-oauth2-boto-plugin = throw "gcs-oauth2-boto-plugin was removed as it depends on the removed boto package"; # Added 2024-09-22
   gdtoolkit = throw "gdtoolkit has been promoted to a top-level attribute name: `pkgs.gdtoolkit`"; # added 2023-02-15
   GeoIP = geoip; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b3a7fb14646b..ce5fe8ff4c07 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4889,8 +4889,6 @@ self: super: with self; {
 
   gbinder-python = callPackage ../development/python-modules/gbinder-python { };
 
-  gbulb = callPackage ../development/python-modules/gbulb { };
-
   gcal-sync = callPackage ../development/python-modules/gcal-sync { };
 
   gcodepy = callPackage ../development/python-modules/gcodepy { };
