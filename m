From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-cli: init at 0.2.2
Date: Sat, 21 Sep 2024 23:45:31 +0000
Message-ID: <343618.patch.a67ab24716a0@nixpkgs.nixlore.dev>
In-Reply-To: <343618@nixpkgs.nixlore.dev>
References: <343618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343618/commits/a67ab24716a045d27b9612279612a953e52b1917
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add command line utility for ente.io, see
https://github.com/ente-io/ente/blob/main/cli/README.md
---
 pkgs/by-name/en/ente-cli/package.nix | 97 ++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/en/ente-cli/package.nix

diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
new file mode 100644
index 000000000000..b35152a3daaa
--- /dev/null
+++ b/pkgs/by-name/en/ente-cli/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  buildGoModule,
+  ente-cli,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  stdenv,
+  testers,
+}:
+let
+  version = "0.2.2";
+
+  canExecute = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+in
+buildGoModule {
+  pname = "ente-cli";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "ente-io";
+    repo = "ente";
+    rev = "refs/tags/cli-v${version}";
+    hash = "sha256-ynbljYl73XwCnt3RUNmOYdrN8FX3sJ+3qDhWa8m2YJs=";
+    sparseCheckout = [ "cli" ];
+  };
+
+  modRoot = "./cli";
+
+  vendorHash = "sha256-Gg1mifMVt6Ma8yQ/t0R5nf6NXbzLZBpuZrYsW48p0mw=";
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.AppVersion=cli-v${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall =
+    ''
+      mv $out/bin/{cli,ente}
+    ''
+    # running ente results in the following errors:
+    # > mkdir /homeless-shelter: permission denied
+    # > error getting password from keyring: exec: "dbus-launch": executable file not found in $PATH
+    # fix by setting ENTE_CLI_CONFIG_PATH to $TMP and ENTE_CLI_SECRETS_PATH to a non existing path
+    # also guarding with `isLinux` because ENTE_CLI_SECRETS_PATH doesn't help on darwin:
+    # > error setting password in keyring: exit status 195
+    #
+    + lib.optionalString (stdenv.buildPlatform.isLinux && canExecute) ''
+      export ENTE_CLI_CONFIG_PATH=$TMP
+      export ENTE_CLI_SECRETS_PATH=$TMP/secrets
+
+      installShellCompletion --cmd ente \
+        --bash <($out/bin/ente completion bash) \
+        --fish <($out/bin/ente completion fish) \
+        --zsh <($out/bin/ente completion zsh)
+    '';
+
+  passthru = {
+    # only works on linux, see comment above about ENTE_CLI_SECRETS_PATH on darwin
+    tests.version = lib.optionalAttrs stdenv.isLinux (
+      testers.testVersion {
+        package = ente-cli;
+        command = ''
+          env ENTE_CLI_CONFIG_PATH=$TMP \
+              ENTE_CLI_SECRETS_PATH=$TMP/secrets \
+              ente version
+        '';
+        version = "Version cli-v${ente-cli.version}";
+      }
+    );
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "cli-(.+)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "CLI client for downloading your data from Ente";
+    longDescription = ''
+      The Ente CLI is a Command Line Utility for exporting data from Ente. It also does a few more things, for example, you can use it to decrypting the export from Ente Auth.
+    '';
+    homepage = "https://github.com/ente-io/ente/tree/main/cli#readme";
+    changelog = "https://github.com/ente-io/ente/releases/tag/cli-v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = [
+      lib.maintainers.zi3m5f
+    ];
+    mainProgram = "ente";
+  };
+}
