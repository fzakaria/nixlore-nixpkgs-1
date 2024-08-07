From: "DarkKronicle" <darkkronicle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nushellPlugins.dbus: init at 0.10.0
Date: Wed, 07 Aug 2024 18:17:06 +0000
Message-ID: <333053.patch.0aeeca6ba2bc@nixpkgs.nixlore.dev>
In-Reply-To: <333053@nixpkgs.nixlore.dev>
References: <333053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333053/commits/0aeeca6ba2bc25eac4b960903e0792b4dc6efdbe
X-GitHub-Login: DarkKronicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/dbus.nix    | 43 +++++++++++++++++++++++++
 pkgs/shells/nushell/plugins/default.nix | 14 ++++++--
 2 files changed, 54 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/shells/nushell/plugins/dbus.nix

diff --git a/pkgs/shells/nushell/plugins/dbus.nix b/pkgs/shells/nushell/plugins/dbus.nix
new file mode 100644
index 000000000000..187cfd3e054b
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/dbus.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  gitUpdater,
+  pkg-config,
+  dbus,
+  IOKit,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nu-plugin-dbus";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "devyn";
+    repo = "nu_plugin_dbus";
+    rev = version;
+    hash = "sha256-XVLX0tCgpf5Vfr00kbQZPWMolzHpkMVYKoBHYylpz48=";
+  };
+
+  passthru.updateScript = gitUpdater { };
+
+  cargoHash = "sha256-6/oG274QG8qq+rgtVtHlBkvaWYvzxuoPGCrHZNMwKzw=";
+
+  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+
+  buildInputs =
+    [ dbus ]
+    ++ lib.optionals stdenv.isDarwin [
+      IOKit
+    ];
+
+  meta = with lib; {
+    description = "Nushell plugin for interacting with D-Bus";
+    homepage = "https://github.com/devyn/nu_plugin_dbus";
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ darkkronicle ];
+    mainProgram = "nu_plugin_dbus";
+    platforms = with platforms; all;
+  };
+}
diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index cdc35b15773b..c762a4fa7205 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -1,10 +1,18 @@
-{ lib, newScope, IOKit, CoreFoundation, Foundation, Security }:
-
-lib.makeScope newScope (self: with self; {
+{
+  lib,
+  callPackage,
+  newScope,
+  IOKit,
+  CoreFoundation,
+  Foundation,
+  Security,
+}:
+lib.makeScope newScope (self: {
   gstat = callPackage ./gstat.nix { inherit Security; };
   formats = callPackage ./formats.nix { inherit IOKit Foundation; };
   polars = callPackage ./polars.nix { inherit IOKit Foundation; };
   query = callPackage ./query.nix { inherit IOKit CoreFoundation; };
   regex = throw "`nu_plugin_regex` is no longer compatible with the current Nushell release.";
   net = callPackage ./net.nix { inherit IOKit CoreFoundation; };
+  dbus = callPackage ./dbus.nix { inherit IOKit; };
 })
