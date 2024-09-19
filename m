From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.bash_env: init at 0.13.0
Date: Thu, 19 Sep 2024 14:07:50 +0000
Message-ID: <343036.patch.59a01e0a9f0b@nixpkgs.nixlore.dev>
In-Reply-To: <343036@nixpkgs.nixlore.dev>
References: <343036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343036/commits/59a01e0a9f0b05e667f1275b10a307f47305e336
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/bash-env.nix | 75 ++++++++++++++++++++++++
 pkgs/shells/nushell/plugins/default.nix  |  1 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/shells/nushell/plugins/bash-env.nix

diff --git a/pkgs/shells/nushell/plugins/bash-env.nix b/pkgs/shells/nushell/plugins/bash-env.nix
new file mode 100644
index 000000000000..406f145414e7
--- /dev/null
+++ b/pkgs/shells/nushell/plugins/bash-env.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  makeWrapper,
+  resholve,
+  nushell,
+  bash,
+  jq,
+  coreutils,
+  IOKit,
+  Foundation,
+}:
+rustPlatform.buildRustPackage {
+  pname = "nu-plugin-bash-env";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "tesujimath";
+    repo = "nu_plugin_bash_env";
+    rev = "0.13.0";
+    hash = "sha256-fWFBGeNqrJj+fT8EusS8VhxoCmncqhQUplPEHOJlqRA=";
+  };
+
+  cargoHash = "sha256-z5pl1QjNLldXuj2ZWPlMEr/IeR9Fx73ZYDisIhEFxnY=";
+  passthru.updateScript = unstableGitUpdater { };
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    IOKit
+    Foundation
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    install -Dm755 $src/scripts/bash_env.sh $out/libexec/bash_env
+  '';
+
+  postFixup = ''
+    ${resholve.phraseSolution "bash_env" {
+      scripts = [ "libexec/bash_env" ];
+      interpreter = "${bash}/bin/bash";
+      inputs = [
+        jq
+        coreutils
+      ];
+      keep = {
+        "source" = [ "$_path" ];
+      };
+    }}
+    wrapProgram $out/bin/nu_plugin_bash_env \
+      --set NU_PLUGIN_BASH_ENV_SCRIPT $out/libexec/bash_env
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    ${nushell}/bin/nu -c "
+      plugin add --plugin-config /tmp/plugins.msgpackz $out/bin/nu_plugin_bash_env
+    "
+    ${nushell}/bin/nu -c "
+      plugin use --plugin-config /tmp/plugins.msgpackz bash_env
+      use $src/tests.nu run_bash_env_tests
+      run_bash_env_tests
+    "
+  '';
+
+  meta = {
+    description = "A Bash environment plugin for Nushell";
+    homepage = "https://github.com/tesujimath/nu_plugin_bash_env";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.misterio77 ];
+  };
+}
diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
index cdc35b15773b..263246245f12 100644
--- a/pkgs/shells/nushell/plugins/default.nix
+++ b/pkgs/shells/nushell/plugins/default.nix
@@ -1,6 +1,7 @@
 { lib, newScope, IOKit, CoreFoundation, Foundation, Security }:
 
 lib.makeScope newScope (self: with self; {
+  bash_env = callPackage ./bash-env.nix { inherit IOKit Foundation; };
   gstat = callPackage ./gstat.nix { inherit Security; };
   formats = callPackage ./formats.nix { inherit IOKit Foundation; };
   polars = callPackage ./polars.nix { inherit IOKit Foundation; };
