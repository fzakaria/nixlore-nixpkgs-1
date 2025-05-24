From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-appraiser: init at 0.2.6
Date: Sat, 24 May 2025 20:30:46 +0000
Message-ID: <410618.patch.a3eecef5694b@nixpkgs.nixlore.dev>
In-Reply-To: <410618@nixpkgs.nixlore.dev>
References: <410618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410618/commits/a3eecef5694b462d0098a234b8d626b0e84946b5
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-appraiser/package.nix | 40 +++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-appraiser/package.nix

diff --git a/pkgs/by-name/ca/cargo-appraiser/package.nix b/pkgs/by-name/ca/cargo-appraiser/package.nix
new file mode 100644
index 000000000000..4f75e1641a79
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-appraiser/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-appraiser";
+  version = "0.2.6";
+
+  src = fetchFromGitHub {
+    owner = "washanhanzi";
+    repo = "cargo-appraiser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XNh+mHom+XpGq8Pz/PZgIXL6f/MHHSlTDzeJbRfgVVY=";
+  };
+
+  cargoHash = "sha256-1p79uBDSgKJs2Ttws7evkr/amnQJ/gaeEX1NUNBhrnE=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  checkFlags = [
+    # uses hardcoded absolute filepath that does not exist
+    "--skip=controller::audit::tests::test_audit_workspace"
+    # uses hardcoded absolute windows filepath
+    "--skip=usecase::document::tests::test_parse"
+  ];
+
+  meta = {
+    description = "LSP server for Cargo.toml files";
+    mainProgram = "cargo-appraiser";
+    homepage = "https://github.com/washanhanzi/cargo-appraiser";
+    changelog = "https://github.com/washanhanzi/cargo-appraiser/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ timon ];
+  };
+})
