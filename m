From: "aftix" <aftix@aftix.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.port-scan: init at 1.0.1-unstable-2024-12-23
Date: Sat, 02 Nov 2024 21:31:21 +0000
Message-ID: <353224.patch.5c3ebe8f83f9@nixpkgs.nixlore.dev>
In-Reply-To: <353224@nixpkgs.nixlore.dev>
References: <353224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353224/commits/5c3ebe8f83f9969be759371f72f6f0f136549fa9
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/default.nix   |  1 +
 pkgs/shells/nushell/plugins/port-scan.nix | 55 +++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/shells/nushell/plugins/port-scan.nix

diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index ada3fb0f1bcd..3dbb0b0a44f3 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -4,6 +4,7 @@ lib.makeScope newScope (self: with self; {
   gstat = callPackage ./gstat.nix { inherit Security; };
   formats = callPackage ./formats.nix { inherit IOKit Foundation; };
   polars = callPackage ./polars.nix { inherit IOKit Foundation; };
+  port-scan = callPackage ./port-scan.nix { inherit IOKit CoreFoundation; nushell-plugin-port-scan = self.port-scan; };
   query = callPackage ./query.nix { inherit IOKit CoreFoundation; };
   net = callPackage ./net.nix { inherit IOKit CoreFoundation; };
   units = callPackage ./units.nix  { inherit IOKit Foundation; };
diff --git a/pkgs/shells/nushell/plugins/port-scan.nix b/pkgs/shells/nushell/plugins/port-scan.nix
new file mode 100644
index 000000000000..8dccde878037
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/port-scan.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  runCommand,
+  lib,
+  rustPlatform,
+  nix-update-script,
+  fetchFromGitHub,
+  CoreFoundation,
+  IOKit,
+  nushell,
+  nushell-plugin-port-scan,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nushell-plugin-port-scan";
+  version = "1.0.1-unstable-2024-12-23";
+
+  src = fetchFromGitHub {
+    owner = "FMotalleb";
+    repo = "nu_plugin_port_scan";
+    rev = "c3307b4bc135621a14a140ed2a8c2b51fd7c070c";
+    hash = "sha256-S0tM3KlC2S1VLZt9lyVif/aGDLMo8U0svS8KmtGUKxE=";
+  };
+
+  cargoHash = "sha256-8QAtHkbXm13cQEriQVH7i030w9i7mgFCD04E5sYP9Q8=";
+
+  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    CoreFoundation
+    IOKit
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.check =
+      let
+        nu = lib.getExe nushell;
+        plugin = lib.getExe nushell-plugin-port-scan;
+      in
+      runCommand "${pname}-test" { } ''
+        touch $out
+        ${nu} -n -c "plugin add --plugin-config $out ${plugin}"
+        ${nu} -n -c "plugin use --plugin-config $out port_scan"
+      '';
+  };
+
+  meta = with lib; {
+    description = "A nushell plugin for scanning ports on a target";
+    mainProgram = "nu_plugin_port_scan";
+    homepage = "https://github.com/FMotalleb/nu_plugin_port_scan";
+    license = licenses.mit;
+    maintainers = with maintainers; [ aftix ];
+    platforms = with platforms; all;
+  };
+}
