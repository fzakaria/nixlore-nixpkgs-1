From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crates-lsp: init at version 0.4.1
Date: Sun, 09 Feb 2025 17:12:36 +0000
Message-ID: <380675.patch.ad2574fdc048@nixpkgs.nixlore.dev>
In-Reply-To: <380675@nixpkgs.nixlore.dev>
References: <380675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380675/commits/ad2574fdc0481c89189d9674519198b17b8315b3
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crates-lsp/package.nix | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/cr/crates-lsp/package.nix

diff --git a/pkgs/by-name/cr/crates-lsp/package.nix b/pkgs/by-name/cr/crates-lsp/package.nix
new file mode 100644
index 000000000000..5e90d0f98306
--- /dev/null
+++ b/pkgs/by-name/cr/crates-lsp/package.nix
@@ -0,0 +1,32 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "crates-lsp";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "MathiasPius";
+    repo = "crates-lsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9+0qgdUn5l9oQQavbnR6rHe5zp5WHhGuRyOXt2Dv8Tw=";
+  };
+
+  cargoHash = "sha256-oS6xi8BH5vCVOimYWsDoW0Na7eUXzeHKKSOwpK9wbu8=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language Server implementation for Cargo.toml";
+    homepage = "https://github.com/MathiasPius/crates-lsp";
+    changelog = "https://github.com/MathiasPius/crates-lsp/blob/v${finalAttrs.version}/CHANGELOG.md";
+    mainProgram = "crates-lsp";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.kpbaks ];
+    platforms = lib.platforms.all;
+  };
+})
