From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koto-ls: init at 0.15.0
Date: Sun, 16 Feb 2025 19:49:26 +0000
Message-ID: <382646.patch.afafc62b9e12@nixpkgs.nixlore.dev>
In-Reply-To: <382646@nixpkgs.nixlore.dev>
References: <382646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382646/commits/afafc62b9e12bc9eacca9e64bbd1c76fba6677c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 594efeee2c0752cc18b36e43866cc139473cab96)
---
 pkgs/by-name/ko/koto-ls/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ko/koto-ls/package.nix

diff --git a/pkgs/by-name/ko/koto-ls/package.nix b/pkgs/by-name/ko/koto-ls/package.nix
new file mode 100644
index 000000000000..2abc348d1f3d
--- /dev/null
+++ b/pkgs/by-name/ko/koto-ls/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "koto-ls";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "koto-lang";
+    repo = "koto-ls";
+    tag = "v${version}";
+    hash = "sha256-6a8xckgpz2/Eb0mQ3ZUL7ywmHA69RMXar/55LUu1UWk=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-sDgLvZcLW2lC0fCMOdSX2OvaqOG1GMfQiwAPit6L2/g=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language server for Koto";
+    homepage = "https://github.com/koto-lang/koto-ls";
+    changelog = "https://github.com/koto-lang/koto-ls/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "koto-ls";
+  };
+}
