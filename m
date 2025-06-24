From: "Hugo McNally" <hugo.mcnally@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fusesoc: Updated to 2.4.3
Date: Tue, 24 Jun 2025 15:53:27 +0000
Message-ID: <419605.patch.b0663c156750@nixpkgs.nixlore.dev>
In-Reply-To: <419605@nixpkgs.nixlore.dev>
References: <419605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419605/commits/b0663c156750412be77e331ec5962c0fdf3d7b86
X-GitHub-Login: HU90m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new `jsonschema2md` dependency isn't actually needed for FuseSoC but
rather it's documentation build, so was removed rather than being
packaged in nixpkgs. This should be fixed upstream in future versions.
---
 doc/release-notes/rl-2511.section.md                 |  2 ++
 pkgs/tools/package-management/fusesoc/default.nix    |  9 +++++++--
 .../fusesoc/fusesoc-without-jsonschema2md.patch      | 12 ++++++++++++
 3 files changed, 21 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/package-management/fusesoc/fusesoc-without-jsonschema2md.patch

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 510a2686dff9..1568d629d999 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -35,6 +35,8 @@
   of the [4.3 release](https://github.com/netbox-community/netbox/releases/tag/v4.2.0),
   make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_3;` in your configuration.
 
+- `fusesoc` has been updated from `2.2.1` to `2.4.3`. This new version should be completely backwards compatible, but introduces new features such as 'mappings'.
+
 ## Other Notable Changes {#sec-nixpkgs-release-25.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/tools/package-management/fusesoc/default.nix b/pkgs/tools/package-management/fusesoc/default.nix
index 58d09ceb1e4a..7541b1fca4e6 100644
--- a/pkgs/tools/package-management/fusesoc/default.nix
+++ b/pkgs/tools/package-management/fusesoc/default.nix
@@ -8,17 +8,21 @@
   pyyaml,
   simplesat,
   ipyxact,
+  argcomplete,
   setuptools-scm,
 }:
 buildPythonPackage rec {
   pname = "fusesoc";
-  version = "2.2.1";
+  version = "2.4.3";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-M36bXBgY8hR33AVDlHoH8PZJG2Bi0KOEI07IMns7R4w=";
+    hash = "sha256-/CWwbLUvUWzQDG0EyfY4IF5G8+NehA/D+OwAuzpkBdU=";
   };
 
+  patches = [ ./fusesoc-without-jsonschema2md.patch ];
+
+  pyproject = true;
   nativeBuildInputs = [ setuptools-scm ];
 
   propagatedBuildInputs = [
@@ -28,6 +32,7 @@ buildPythonPackage rec {
     pyyaml
     simplesat
     ipyxact
+    argcomplete
   ];
 
   pythonImportsCheck = [ "fusesoc" ];
diff --git a/pkgs/tools/package-management/fusesoc/fusesoc-without-jsonschema2md.patch b/pkgs/tools/package-management/fusesoc/fusesoc-without-jsonschema2md.patch
new file mode 100644
index 000000000000..99be15788f6b
--- /dev/null
+++ b/pkgs/tools/package-management/fusesoc/fusesoc-without-jsonschema2md.patch
@@ -0,0 +1,12 @@
+diff --git i/pyproject.toml w/pyproject.toml
+index 5c80b63..d216fd4 100644
+--- i/pyproject.toml
++++ w/pyproject.toml
+@@ -30,7 +30,6 @@ dependencies = [
+   "pyyaml>=6.0",
+   "simplesat>=0.9.1",
+   "fastjsonschema",
+-  "jsonschema2md",
+   "argcomplete",
+ ]
+ requires-python = ">=3.6, <4"
