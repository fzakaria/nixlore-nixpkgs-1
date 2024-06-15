From: "Sergio Ribera" <56278796+SergioRibera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-pretty-test: init at 0.2.5
Date: Sat, 15 Jun 2024 21:03:38 +0000
Message-ID: <320137.patch.2f76f0a5c410@nixpkgs.nixlore.dev>
In-Reply-To: <320137@nixpkgs.nixlore.dev>
References: <320137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320137/commits/2f76f0a5c410a143d34bd194542ea212f522e2fc
X-GitHub-Login: SergioRibera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-pretty-test/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-pretty-test/package.nix

diff --git a/pkgs/by-name/ca/cargo-pretty-test/package.nix b/pkgs/by-name/ca/cargo-pretty-test/package.nix
new file mode 100644
index 000000000000..eee478bd922f
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-pretty-test/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "cargo-pretty-test";
+  version = "0.2.5";
+
+  src = fetchFromGitHub {
+    owner = "josecelano";
+    repo = "cargo-pretty-test";
+    rev = "23e7a940f1e3c4a778f0ed1aebb67a31b5a85c70";
+    hash = "sha256-VnnhSgvNfqXLKTYe+Sef9H80+Ym7BBo7Jnfd2eMWF4U=";
+  };
+
+  cargoHash = "sha256-oi0kepWW8AX0ysf9vjdBDAdS+wKPmJl8SKLTAfsXRxs=";
+
+  meta = with lib; {
+    description = "A console command to format cargo test output";
+    homepage = "https://github.com/josecelano/cargo-pretty-test";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sergioribera ];
+    mainProgram = "cargo-pretty-test";
+  };
+}
