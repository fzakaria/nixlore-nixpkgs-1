From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-metrics: init at 0.2.6
Date: Sun, 01 Jun 2025 14:58:05 +0000
Message-ID: <412961.patch.8a7602273eab@nixpkgs.nixlore.dev>
In-Reply-To: <412961@nixpkgs.nixlore.dev>
References: <412961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412961/commits/8a7602273eaba7c142f4109f9d97b5bdceb772af
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/gi/git-metrics/package.nix | 53 +++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-metrics/package.nix

diff --git a/pkgs/by-name/gi/git-metrics/package.nix b/pkgs/by-name/gi/git-metrics/package.nix
new file mode 100644
index 000000000000..2feb6130a082
--- /dev/null
+++ b/pkgs/by-name/gi/git-metrics/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  gitMinimal,
+  rustPlatform,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "git-metrics";
+  version = "0.2.6";
+
+  src = fetchFromGitHub {
+    owner = "jdrouet";
+    repo = "git-metrics";
+    tag = "v${version}";
+    hash = "sha256-SdA/FpdrbC36Ny7aBpTUvFldbYXyajSqWGheaDPHYoE=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-e4CdpwoFl8leV5HJWkWBpvPrVrk+7vq49yTPkpeQ2Ng=";
+
+  buildInputs = [
+    openssl
+  ];
+
+  nativeCheckInputs = [
+    pkg-config
+    gitMinimal
+  ];
+
+  checkFlags = [
+    # requires git author information to be detectable
+    "--skip=tests::check_budget::execute::with_command_backend"
+    "--skip=tests::check_budget::execute::with_git2_backend"
+    "--skip=tests::conflict_different::execute::with_command_backend"
+    "--skip=tests::conflict_different::execute::with_git2_backend"
+    "--skip=tests::display_diff::execute"
+    "--skip=tests::simple_use_case::execute::with_command_backend"
+    "--skip=tests::simple_use_case::execute::with_git2_backend"
+  ];
+
+  meta = {
+    homepage = "https://github.com/jdrouet/git-metrics";
+    description = "Git extension to be able to track metrics about your project, within the git repository";
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+    ];
+    mainProgram = "git-metrics";
+  };
+}
