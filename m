From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpitPlugins.cockpit-machines: init at 323
Date: Tue, 19 Nov 2024 16:27:50 +0000
Message-ID: <357323.patch.709ce890ae0f@nixpkgs.nixlore.dev>
In-Reply-To: <357323@nixpkgs.nixlore.dev>
References: <357323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357323/commits/709ce890ae0fc18865b0b285494b3e554296841a
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../cockpit/cockpit-machines/default.nix      | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +
 pkgs/top-level/cockpit-plugins.nix            | 13 +++++
 3 files changed, 73 insertions(+)
 create mode 100644 pkgs/servers/monitoring/cockpit/cockpit-machines/default.nix
 create mode 100644 pkgs/top-level/cockpit-plugins.nix

diff --git a/pkgs/servers/monitoring/cockpit/cockpit-machines/default.nix b/pkgs/servers/monitoring/cockpit/cockpit-machines/default.nix
new file mode 100644
index 000000000000..59f0b47b9df9
--- /dev/null
+++ b/pkgs/servers/monitoring/cockpit/cockpit-machines/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  cockpit,
+  nodejs,
+  gettext,
+  writeShellScriptBin,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cockpit-machines";
+  version = "323";
+
+  src = fetchFromGitHub {
+    owner = "cockpit-project";
+    repo = "cockpit-machines";
+    rev = "refs/tags/${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-7JWUwYGnxPq+/B1MXu8cOMptvj8P1htlgF2yOtVaNH4=";
+
+    postFetch = ''
+      cp $out/node_modules/.package-lock.json $out/package-lock.json
+    '';
+  };
+
+  buildInputs = [
+    nodejs
+    gettext
+    (writeShellScriptBin "git" "true")
+  ];
+
+  cockpitSrc = cockpit.src;
+
+  postPatch = ''
+    mkdir -p pkg; cp -r $cockpitSrc/pkg/lib pkg
+    mkdir -p test; cp -r $cockpitSrc/test/static-code test
+    mkdir -p test; cp -r $cockpitSrc/test/common test
+
+    substituteInPlace Makefile \
+      --replace-fail '$(MAKE) package-lock.json' 'true' \
+      --replace-fail '$(COCKPIT_REPO_FILES) | tar x' "" \
+      --replace-fail '/usr/local' "$out"
+    patchShebangs build.js
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Cockpit UI for virtual machines";
+    homepage = "https://github.com/cockpit-project/cockpit-machines";
+    changelog = "https://github.com/cockpit-project/cockpit-machines/releases/tag/${finalAttrs.version}";
+    license = [ lib.licenses.lgpl21 ];
+    maintainers = [ lib.maintainers.lucasew ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba67980dc0d3..f4f72e170704 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16964,6 +16964,9 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
+  cockpitPlugins = recurseIntoAttrs
+    (callPackage ./cockpit-plugins.nix {} cockpit);
+
   construoBase = lowPrio (callPackage ../games/construo {
     libGL = null;
     libGLU = null;
diff --git a/pkgs/top-level/cockpit-plugins.nix b/pkgs/top-level/cockpit-plugins.nix
new file mode 100644
index 000000000000..0ec95f38333a
--- /dev/null
+++ b/pkgs/top-level/cockpit-plugins.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  newScope,
+  pkgs,
+  config,
+}:
+
+cockpit:
+(lib.makeScope newScope (self: {
+  inherit cockpit;
+
+  cockpit-machines = self.callPackage ../servers/monitoring/cockpit/cockpit-machines { };
+}))
