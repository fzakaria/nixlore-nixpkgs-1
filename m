From: "Levizor" <levizorri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tray-tui: init at 0.1.0
Date: Wed, 26 Feb 2025 18:25:02 +0000
Message-ID: <385338.patch.979c08d17193@nixpkgs.nixlore.dev>
In-Reply-To: <385338@nixpkgs.nixlore.dev>
References: <385338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385338/commits/979c08d171936c61bc2f6331226c04704c0a1e43
X-GitHub-Login: Levizor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tray-tui/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/tr/tray-tui/package.nix

diff --git a/pkgs/by-name/tr/tray-tui/package.nix b/pkgs/by-name/tr/tray-tui/package.nix
new file mode 100644
index 000000000000..b5ec1b212f41
--- /dev/null
+++ b/pkgs/by-name/tr/tray-tui/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tray-tui";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Levizor";
+    repo = "tray-tui";
+    tag = version;
+    hash = "sha256-N/ECG8J1wVoMevj3sDHiZiXIWmb6gKQFUfK0BiNHICM=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-COz4tY6VwjpwxLNe7JIs8CBXlQyQIaDhMQkeZRKk5Zs=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd tray-tui \
+      --bash <($out/bin/tray-tui --completions bash) \
+      --zsh <($out/bin/tray-tui --completions zsh) \
+      --fish <($out/bin/tray-tui --completions fish)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "System tray in your terminal";
+    homepage = "https://github.com/Levizor/tray-tui";
+    license = lib.licenses.mit;
+    mainProgram = "tray-tui";
+    maintainers = with lib.maintainers; [ Levizor ];
+    platforms = lib.platforms.linux;
+  };
+}
