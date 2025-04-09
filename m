From: "Chad Crawford" <chad@cacrawford.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] omnicli: init at 2025.4.0
Date: Wed, 09 Apr 2025 17:20:26 +0000
Message-ID: <397421.patch.fe388d3f91d1@nixpkgs.nixlore.dev>
In-Reply-To: <397421@nixpkgs.nixlore.dev>
References: <397421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397421/commits/fe388d3f91d1ed84a9748619b3c865b56ea01583
X-GitHub-Login: chadac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnicli/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/om/omnicli/package.nix

diff --git a/pkgs/by-name/om/omnicli/package.nix b/pkgs/by-name/om/omnicli/package.nix
new file mode 100644
index 000000000000..5027f05212e2
--- /dev/null
+++ b/pkgs/by-name/om/omnicli/package.nix
@@ -0,0 +1,52 @@
+{
+  fetchFromGitHub,
+  lib,
+  openssl,
+  perl,
+  pkg-config,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "omnicli";
+  version = "2025.4.0";
+
+  src = fetchFromGitHub {
+    owner = "xaf";
+    repo = "omni";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NRazjD20mmpe8dOoJNu8e/H8IRRkf/MLGKIxbw26Vbk=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-dn5epW07HO6c4sSNhhg4oZjPPYWKkxG+a7i1CrQNcok=";
+
+  nativeBuildInputs = [
+    pkg-config
+    perl
+  ];
+
+  buildInputs = [ openssl ];
+
+  patchPhase = ''
+    substituteInPlace Cargo.toml \
+      --replace 'version = "0.0.0-git"' 'version = "${finalAttrs.version}"'
+    substituteInPlace Cargo.lock \
+      --replace 'version = "0.0.0-git"' 'version = "${finalAttrs.version}"'
+  '';
+
+  checkPhase = ''
+    cargo test -- \
+      --skip internal::cache::up_environments::tests::up_environment::test_new_and_init \
+      --skip internal::config::up::cargo_install::tests::install \
+      --skip internal::config::up::github_release::tests::up
+  '';
+
+  meta = {
+    homepage = "https://omnicli.dev/";
+    description = "Omnipotent dev tool";
+    changelog = "https://github.com/xaf/omni/releaes/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl21;
+    maintainers = [ lib.maintainers.chadac ];
+    mainProgram = "omni";
+  };
+})
