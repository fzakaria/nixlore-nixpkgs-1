From: "Noah765" <noland62007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rinf_cli: init at 8.8.1
Date: Mon, 02 Jun 2025 12:51:48 +0000
Message-ID: <413223.patch.1b2fc5d998bd@nixpkgs.nixlore.dev>
In-Reply-To: <413223@nixpkgs.nixlore.dev>
References: <413223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413223/commits/1b2fc5d998bd9758c88f4b53e1377e466870803f
X-GitHub-Login: Noah765
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rinf_cli/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ri/rinf_cli/package.nix

diff --git a/pkgs/by-name/ri/rinf_cli/package.nix b/pkgs/by-name/ri/rinf_cli/package.nix
new file mode 100644
index 000000000000..a0058fec3b51
--- /dev/null
+++ b/pkgs/by-name/ri/rinf_cli/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rinf_cli";
+  version = "8.8.1";
+
+  src = fetchFromGitHub {
+    owner = "cunarist";
+    repo = "rinf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Nqzc3GXOXl+0zBOUQN58ib9HvVRMKymHckw9KGoKKyU=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/rust_crate_cli";
+
+  cargoHash = "sha256-R55WVlVR5gjg4U4Icp379dXUp9tJAR0eTZy6glzA7nk=";
+
+  meta = {
+    description = "Framework for creating cross-platform Rust apps leveraging Flutter";
+    homepage = "https://rinf.cunarist.com";
+    changelog = "https://github.com/cunarist/rinf/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Noah765 ];
+    mainProgram = "rinf";
+  };
+})
