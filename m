From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] emiluaPlugins.beast: init at 1.1.0
Date: Thu, 05 Sep 2024 20:24:31 +0000
Message-ID: <339898.patch.278b2dfe7159@nixpkgs.nixlore.dev>
In-Reply-To: <339898@nixpkgs.nixlore.dev>
References: <339898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339898/commits/278b2dfe7159e61e85c091f625605057a3538361
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../emilua-plugins/beast/default.nix          | 28 +++++++++++++++++++
 .../interpreters/emilua/default.nix           |  8 ++++--
 pkgs/top-level/emilua-plugins.nix             |  1 +
 3 files changed, 35 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/emilua-plugins/beast/default.nix

diff --git a/pkgs/development/emilua-plugins/beast/default.nix b/pkgs/development/emilua-plugins/beast/default.nix
new file mode 100644
index 000000000000..13adc424bfe2
--- /dev/null
+++ b/pkgs/development/emilua-plugins/beast/default.nix
@@ -0,0 +1,28 @@
+{ stdenv
+, emilua
+, meson
+, gperf
+, ninja
+, asciidoctor
+, pkg-config
+, fetchFromGitLab
+, gitUpdater
+}:
+
+stdenv.mkDerivation (self: {
+  pname = "emilua_beast";
+  version = "1.1.0";
+
+  src = fetchFromGitLab {
+    owner = "emilua";
+    repo = "beast";
+    rev = "v${self.version}";
+    hash = "sha256-HvfEigHJTZelPvHFk22PWxkTFEajHJXfiCndxXHVgq8=";
+  };
+
+  buildInputs = [ emilua asciidoctor gperf ];
+
+  nativeBuildInputs = [ meson pkg-config ninja ];
+
+  passthru.updateScript = gitUpdater {rev-prefix="v";};
+})
diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index caf54788f440..bdacb3a5c087 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -47,7 +47,10 @@ let
       EOF
     '';
   };
+
+  boost = boost182;
 in
+
 stdenv.mkDerivation (self: {
   pname = "emilua";
   version = "0.10.1";
@@ -59,9 +62,9 @@ stdenv.mkDerivation (self: {
     hash = "sha256-D6XKXik9nWQ6t6EF6dLbRGB60iFbPUM8/H8iFAz1QlE=";
   };
 
-  buildInputs = [
+  propagatedBuildInputs = [
     luajit_openresty
-    boost182
+    boost
     fmt
     ncurses
     serd
@@ -109,6 +112,7 @@ stdenv.mkDerivation (self: {
 
   passthru = {
     updateScript = gitUpdater {rev-prefix = "v";};
+    inherit boost;
     sitePackages = "lib/emilua-${(lib.concatStringsSep "." (lib.take 2 (lib.splitVersion self.version)))}";
   };
 
diff --git a/pkgs/top-level/emilua-plugins.nix b/pkgs/top-level/emilua-plugins.nix
index e411b696900f..2d0d3a087589 100644
--- a/pkgs/top-level/emilua-plugins.nix
+++ b/pkgs/top-level/emilua-plugins.nix
@@ -3,4 +3,5 @@
 emilua:
   (lib.makeScope newScope (self: {
     inherit emilua;
+    beast = self.callPackage ../development/emilua-plugins/beast {};
   }))
