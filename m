From: =?utf-8?q?G=C3=A9za_Ahsendorf?= <gezaahs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] illuminanced: init at 1.0.2
Date: Sat, 14 Jun 2025 09:33:35 +0000
Message-ID: <416655.patch.5e3c0b8ab39f@nixpkgs.nixlore.dev>
In-Reply-To: <416655@nixpkgs.nixlore.dev>
References: <416655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416655/commits/5e3c0b8ab39f8fb491ad4aa99e708cdc114040b9
X-GitHub-Login: DynamicGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package Request #348320. Release notes: https://github.com/mikhail-m1/illuminanced/releases/tag/1.0.2
---
 pkgs/by-name/il/illuminanced/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/il/illuminanced/package.nix

diff --git a/pkgs/by-name/il/illuminanced/package.nix b/pkgs/by-name/il/illuminanced/package.nix
new file mode 100644
index 000000000000..4151fd7b58e4
--- /dev/null
+++ b/pkgs/by-name/il/illuminanced/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "illuminanced";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "mikhail-m1";
+    repo = "illuminanced";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-ZEVma0uj9rsWB+vfUL7w3dHxI/ppBCG23TirGE+RREk=";
+  };
+
+  cargoHash = "sha256-kPWoQ6rE4wBjmqQLNPY4UWJt/AOgr+eVKY0ZK7B4K1A=";
+
+  preBuild = ''
+    substituteInPlace src/main.rs \
+      --replace-fail /usr/local/etc/illuminanced.toml $out/share/illuminanced/illuminanced.toml
+  '';
+
+  postInstall = ''
+    install -Dm0644 illuminanced.toml $out/share/illuminanced/illuminanced.toml
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Ambient Light Sensor Daemon for Linux";
+    homepage = "https://github.com/mikhail-m1/illuminanced";
+    changelog = "https://github.com/mikhail-m1/illuminanced/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      dynamicgoose
+    ];
+    mainProgram = "illuminanced";
+    platforms = lib.platforms.linux;
+  };
+})
