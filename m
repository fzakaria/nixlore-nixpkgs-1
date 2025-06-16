From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wac-cli: init at 0.7.0
Date: Mon, 16 Jun 2025 20:00:29 +0000
Message-ID: <417339.patch.09a1a8eee6dc@nixpkgs.nixlore.dev>
In-Reply-To: <417339@nixpkgs.nixlore.dev>
References: <417339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417339/commits/09a1a8eee6dccb593bfc1f312512a83ddf48fc12
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wac-cli/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/wa/wac-cli/package.nix

diff --git a/pkgs/by-name/wa/wac-cli/package.nix b/pkgs/by-name/wa/wac-cli/package.nix
new file mode 100644
index 000000000000..e5666df0aa99
--- /dev/null
+++ b/pkgs/by-name/wa/wac-cli/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  name = "wac-cli";
+  version = "0.7.0";
+  src = fetchFromGitHub {
+    owner = "bytecodealliance";
+    repo = "wac";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VJq7xWTQcvXSzwCqdU53GNAk778f/Xp0IAomsD3c8pQ=";
+  };
+
+  cargoHash = "sha256-connilUNS+BKdVXDPCSA+QY/DY3wVt+SzxGAto8eeZE=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "WebAssembly Composition (WAC) tooling";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/bytecodealliance/wac";
+    maintainers = with lib.maintainers; [ water-sucks ];
+    mainProgram = "wac";
+  };
+})
