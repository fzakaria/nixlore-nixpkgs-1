From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-diffutils: init at 0.4.2
Date: Wed, 12 Mar 2025 20:53:37 +0000
Message-ID: <389354.patch.e18b38b478d4@nixpkgs.nixlore.dev>
In-Reply-To: <389354@nixpkgs.nixlore.dev>
References: <389354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389354/commits/e18b38b478d4c5853b24442461e3b7a487d450b3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-diffutils/package.nix | 42 ++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/uu/uutils-diffutils/package.nix

diff --git a/pkgs/by-name/uu/uutils-diffutils/package.nix b/pkgs/by-name/uu/uutils-diffutils/package.nix
new file mode 100644
index 000000000000..6ef7caa0c821
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-diffutils/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uutils-diffutils";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "diffutils";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IAgrCkhUC2Tkh+OM1lorpmD0GpsHUauLgU0KcmsvKb4=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-SiZIp0rJXl0ZqKaxLPtV1nypxSqKXW+NoFLxCVpW4OY=";
+
+  checkFlags = [
+    # called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
+    "--skip=ed_diff::tests::test_permutations"
+    "--skip=ed_diff::tests::test_permutations_reverse"
+    "--skip=ed_diff::tests::test_permutations_empty_lines"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    changelog = "https://github.com/uutils/diffutils/releases/tag/${finalAttrs.version}";
+    description = "Drop-in replacement of diffutils in Rust";
+    homepage = "https://github.com/uutils/diffutils";
+    license = lib.licenses.mit;
+    mainProgram = "diffutils";
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.unix;
+  };
+})
