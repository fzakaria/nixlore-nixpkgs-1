From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_cargo-semver-checks:_don=E2=80=99t_require_Git_for_?= =?utf-8?q?tests?=
Date: Wed, 14 Aug 2024 22:32:55 +0000
Message-ID: <334718.patch.fcea203a7006@nixpkgs.nixlore.dev>
In-Reply-To: <334718@nixpkgs.nixlore.dev>
References: <334718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334718/commits/fcea203a7006402d7bb72fb20f380b6201444756
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-semver-checks/default.nix           | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-semver-checks/default.nix b/pkgs/development/tools/rust/cargo-semver-checks/default.nix
index 704ec34e654e..a219cbd41d1d 100644
--- a/pkgs/development/tools/rust/cargo-semver-checks/default.nix
+++ b/pkgs/development/tools/rust/cargo-semver-checks/default.nix
@@ -31,10 +31,6 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
-  nativeCheckInputs = [
-    git
-  ];
-
   checkFlags = [
     # requires internet access
     "--skip=detects_target_dependencies"
@@ -42,7 +38,10 @@ rustPlatform.buildRustPackage rec {
 
   preCheck = ''
     patchShebangs scripts/regenerate_test_rustdocs.sh
-    git init
+    substituteInPlace scripts/regenerate_test_rustdocs.sh \
+      --replace-fail \
+        'TOPLEVEL="$(git rev-parse --show-toplevel)"' \
+        "TOPLEVEL=$PWD"
     scripts/regenerate_test_rustdocs.sh
   '';
 
