From: "aftix" <aftix@aftix.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.strutils: init at 0.10.0
Date: Wed, 23 Oct 2024 00:22:27 +0000
Message-ID: <350587.patch.e9cbde40999b@nixpkgs.nixlore.dev>
In-Reply-To: <350587@nixpkgs.nixlore.dev>
References: <350587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350587/commits/e9cbde40999b207a58bb94ebb3a7e4d67590454b
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/default.nix  |  1 +
 pkgs/shells/nushell/plugins/strutils.nix | 55 ++++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/shells/nushell/plugins/strutils.nix

diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index 25900d9aa960..a15b5de90b35 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -25,6 +25,7 @@ lib.makeScope newScope (
       nushell_plugin_dbus = self.dbus;
     };
     skim = callPackage ./skim.nix { inherit IOKit CoreFoundation; };
+    strutils = callPackage ./strutils.nix { inherit IOKit CoreFoundation; };
   }
   // lib.optionalAttrs config.allowAliases {
     regex = throw "`nu_plugin_regex` is no longer compatible with the current Nushell release.";
diff --git a/pkgs/shells/nushell/plugins/strutils.nix b/pkgs/shells/nushell/plugins/strutils.nix
new file mode 100644
index 000000000000..7fbefd501c70
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/strutils.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  runCommand,
+  lib,
+  rustPlatform,
+  nix-update-script,
+  fetchFromGitHub,
+  IOKit,
+  CoreFoundation,
+  nushell,
+  strutils,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "nu_plugin_strutils";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "fdncred";
+    repo = pname;
+    tag = version;
+    hash = "sha256-JXlxQtTNOAYf+ZSsiwKe4jKdj2eF0QLslhTRI5rwf+s=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-9bUGg5dqky20wwWjUMo99FuueFNzxDs15wz6HV2yB3I=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ rustPlatform.bindgenHook ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    IOKit
+    CoreFoundation
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.check =
+      let
+        nu = lib.getExe nushell;
+        plugin = lib.getExe strutils;
+      in
+      runCommand "${pname}-test" { } ''
+        touch $out
+        ${nu} -n -c "plugin add --plugin-config $out ${plugin}"
+        ${nu} -n -c "plugin use --plugin-config $out strutils"
+      '';
+  };
+
+  meta = with lib; {
+    description = "A nushell plugin that implements additional string utilities beyond the built-in commands";
+    mainProgram = "nu_plugin_strutils";
+    homepage = "https://github.com/fdncred/nu_plugin_strutils";
+    license = licenses.mit;
+    maintainers = [ maintainers.aftix ];
+    platforms = platforms.all;
+  };
+}
