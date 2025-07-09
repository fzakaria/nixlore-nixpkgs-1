From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuitime: init at 1.0.1
Date: Wed, 09 Jul 2025 01:15:35 +0000
Message-ID: <423674.patch.60a7b7a7d446@nixpkgs.nixlore.dev>
In-Reply-To: <423674@nixpkgs.nixlore.dev>
References: <423674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423674/commits/60a7b7a7d446370e2a2f7fc253171c840cdec81b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuitime/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/tu/tuitime/package.nix

diff --git a/pkgs/by-name/tu/tuitime/package.nix b/pkgs/by-name/tu/tuitime/package.nix
new file mode 100644
index 000000000000..61ec17ab0ca9
--- /dev/null
+++ b/pkgs/by-name/tu/tuitime/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tuime";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "nthnd";
+    repo = "tuime";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9CGktRXx7IZ0yv/U78SWSifJ6YBIiV8cf5Dq60PPCcQ=";
+  };
+
+  cargoHash = "sha256-3jqZ4x2ifvlFI7OcUye+pJ7wdPGcEo1z2PzcWR4xrkU=";
+
+  meta = {
+    description = "Tui clock written in rust";
+    homepage = "https://github.com/nthnd/tuime";
+    changelog = "https://github.com/nthnd/tuime/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "tuime";
+  };
+})
