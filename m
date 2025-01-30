From: "Angelos Stylianidis" <agathangelos.stylianidis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snarkvm: init at 1.2.1
Date: Thu, 30 Jan 2025 19:37:54 +0000
Message-ID: <378103.patch.dcee96ea6399@nixpkgs.nixlore.dev>
In-Reply-To: <378103@nixpkgs.nixlore.dev>
References: <378103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378103/commits/dcee96ea6399c4394f7a0f9db9447fd7cfb5510d
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../0001-remove-update-subcommand.patch       | 13 ++++
 pkgs/by-name/sn/snarkvm/package.nix           | 60 +++++++++++++++++++
 3 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/sn/snarkvm/0001-remove-update-subcommand.patch
 create mode 100644 pkgs/by-name/sn/snarkvm/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9d1d1f3e2b19..a42045189ed1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1643,6 +1643,12 @@
     matrix = "@schuelermine:matrix.org";
     keys = [ { fingerprint = "CDBF ECA8 36FE E340 1CEB  58FF BA34 EE1A BA3A 0955"; } ];
   }; # currently on hiatus, please do not ping until this notice is removed (or if it’s been like two years)
+  anstylian = {
+    email = "agathangelos.stylianidis@gmail.com";
+    github = "anstylian";
+    githubId = 11269403;
+    name = "Angelos Stylinidis";
+  };
   anthonyroussel = {
     email = "anthony@roussel.dev";
     github = "anthonyroussel";
diff --git a/pkgs/by-name/sn/snarkvm/0001-remove-update-subcommand.patch b/pkgs/by-name/sn/snarkvm/0001-remove-update-subcommand.patch
new file mode 100644
index 000000000000..6554eae6bcf5
--- /dev/null
+++ b/pkgs/by-name/sn/snarkvm/0001-remove-update-subcommand.patch
@@ -0,0 +1,13 @@
+diff --git a/vm/cli/cli.rs b/vm/cli/cli.rs
+index 6597cf101..06c829f56 100644
+--- a/vm/cli/cli.rs
++++ b/vm/cli/cli.rs
+@@ -62,7 +62,7 @@ impl Command {
+             Self::Execute(command) => command.parse(),
+             Self::New(command) => command.parse(),
+             Self::Run(command) => command.parse(),
+-            Self::Update(command) => command.parse(),
++            Self::Update(_) => anyhow::bail!("Package must be updated via Nix."),
+         }
+     }
+ }
diff --git a/pkgs/by-name/sn/snarkvm/package.nix b/pkgs/by-name/sn/snarkvm/package.nix
new file mode 100644
index 000000000000..f510844cc8df
--- /dev/null
+++ b/pkgs/by-name/sn/snarkvm/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  curl,
+}:
+rustPlatform.buildRustPackage {
+  pname = "snarkvm";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "ProvableHQ";
+    repo = "snarkVM";
+    rev = "59b109c42d9188b8f8f361fd1eca2f134f045196";
+    hash = "sha256-XpadXcWKa3Eev/BjmNCQLlQlYkniDgge5CxDUBBDSeU=";
+  };
+
+  patch = [
+    ./0001-remove-update-subcommand.patch
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Hehi2CCRkY4qnF9EitmmY3cSbLL4MKdLWQOS4kLyRr4=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      curl
+    ];
+
+  # This test are skipped because they require a internet connection to download some files
+  checkFlags = [
+    "skip=package::tests::test_package_run_and_execute_match"
+    "skip=file::prover::tests::test_create_and_open"
+    "skip=file::verifier::tests::test_create_and_open"
+    "skip=package::is_build_required::tests::test_prebuilt_package_does_not_rebuild"
+    "skip=package::clean::tests::test_clean"
+    "skip=package::run::tests::test_run"
+    "skip=package::build::tests::test_build"
+    "skip=package::deploy::tests::test_deploy"
+    "skip=package::run::tests::test_run_with_nested_imports"
+    "skip=package::deploy::tests::test_deploy_with_import"
+    "skip=package::clean::tests::test_clean_with_import"
+    "skip=package::run::tests::test_run_with_import"
+    "skip=package::build::tests::test_build_with_import"
+  ];
+
+  meta = {
+    description = "Zero-knowledge virtual machine";
+    homepage = "https://github.com/ProvableHQ/snarkVM";
+    maintainers = with lib.maintainers; [ anstylian ];
+    license = [ lib.licenses.asl20 ];
+    platforms = lib.platforms.unix;
+  };
+}
