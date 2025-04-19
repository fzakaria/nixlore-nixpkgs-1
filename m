From: "aviac" <aviac@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-server-runner: init at 1.0.0
Date: Sat, 19 Apr 2025 18:48:03 +0000
Message-ID: <400146.patch.0e1111974587@nixpkgs.nixlore.dev>
In-Reply-To: <400146@nixpkgs.nixlore.dev>
References: <400146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400146/commits/0e1111974587083ed5d6a6ff592c28b89f09dbb3
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: awwpotato <awwpotato@voidq.com>
---
 .../by-name/wa/wasm-server-runner/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/wa/wasm-server-runner/package.nix

diff --git a/pkgs/by-name/wa/wasm-server-runner/package.nix b/pkgs/by-name/wa/wasm-server-runner/package.nix
new file mode 100644
index 000000000000..31f9f142b7be
--- /dev/null
+++ b/pkgs/by-name/wa/wasm-server-runner/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "wasm-server-runner";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "jakobhellermann";
+    repo = "wasm-server-runner";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3ARVVA+W9IS+kpV8j5lL/z6/ZImDaA+m0iEEQ2mSiTw=";
+  };
+
+  cargoHash = "sha256-FrnCmfSRAePZuWLC1/iRJ87CwLtgWRpbk6nJLyQQIT8=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cargo run for the browser";
+    mainProgram = "wasm-server-runner";
+    homepage = "https://github.com/jakobhellermann/wasm-server-runner";
+    changelog = "https://github.com/jakobhellermann/wasm-server-runner/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.robwalt ];
+  };
+})
