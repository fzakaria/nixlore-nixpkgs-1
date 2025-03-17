From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yay: init at 12.4.2
Date: Mon, 17 Mar 2025 14:30:46 +0000
Message-ID: <390689.patch.56d31751e3b8@nixpkgs.nixlore.dev>
In-Reply-To: <390689@nixpkgs.nixlore.dev>
References: <390689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390689/commits/56d31751e3b83368db571f75351b52e46288150a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yay/package.nix | 73 +++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ya/yay/package.nix

diff --git a/pkgs/by-name/ya/yay/package.nix b/pkgs/by-name/ya/yay/package.nix
new file mode 100644
index 000000000000..27e454f6bc6d
--- /dev/null
+++ b/pkgs/by-name/ya/yay/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  pacman,
+  libarchive,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "yay";
+  version = "12.4.2";
+
+  src = fetchFromGitHub {
+    owner = "Jguer";
+    repo = "yay";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QLkqpeHVdR9dxhSGl2wQ7WL1mX6JJm3z6pLeI37z3oM=";
+  };
+
+  vendorHash = "sha256-BKxhRa2y/liBDtMLg0Rlf/ysjQOgIaFjXbPWYBw53Po=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = [
+    pacman
+    libarchive
+  ];
+
+  env.CGO_ENABLED = 1;
+
+  checkFlags =
+    let
+      skippedTests = [
+        # need fhs
+        "TestAlpmExecutor"
+        "TestBuildRuntime"
+        "TestPacmanConf"
+        # need su/sudo/doas
+        "TestNewConfig"
+        "TestNewConfigAURDEST"
+        "TestNewConfigAURDESTTildeExpansion"
+        "TestConfiguration_setPrivilegeElevator"
+        "TestConfiguration_setPrivilegeElevator_su"
+        "TestConfiguration_setPrivilegeElevator_no_path"
+        "TestConfiguration_setPrivilegeElevator_doas"
+        "TestConfiguration_setPrivilegeElevator_pacman_auth_doas"
+        "TestConfiguration_setPrivilegeElevator_custom_script"
+        "TestConfiguration_setPrivilegeElevator_pacman_auth_sudo"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  postInstall =
+    ''
+      installManPage doc/yay.8
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --name yay.bash --bash completions/bash
+      installShellCompletion --name yay.fish --fish completions/fish
+      installShellCompletion --name _yay --zsh completions/zsh
+    '';
+
+  meta = {
+    description = "AUR Helper written in Go";
+    homepage = "https://github.com/Jguer/yay";
+    mainProgram = "yay";
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+})
