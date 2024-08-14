From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustlings: init at 6.2.0
Date: Wed, 14 Aug 2024 12:34:05 +0000
Message-ID: <334610.patch.bc9cbcde0ec2@nixpkgs.nixlore.dev>
In-Reply-To: <334610@nixpkgs.nixlore.dev>
References: <334610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334610/commits/bc9cbcde0ec2d8086422c46e7904537270c39d50
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustlings/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustlings/package.nix

diff --git a/pkgs/by-name/ru/rustlings/package.nix b/pkgs/by-name/ru/rustlings/package.nix
new file mode 100644
index 000000000000..1d2e83b9739f
--- /dev/null
+++ b/pkgs/by-name/ru/rustlings/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cargo,
+  rustc,
+  clippy,
+  makeWrapper,
+}:
+let
+  pname = "rustlings";
+  version = "6.2.0";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
+  src = fetchFromGitHub {
+    owner = "rust-lang";
+    repo = "rustlings";
+    rev = "v${version}";
+    hash = "sha256-BVmiMIIx8YEO57FO0ZpsCQcim68mn7NHpAOO86dZqlI=";
+  };
+
+  cargoHash = "sha256-ZupwPw/bfeN+s7IWXbY21K/ODXSaYef+IDDpBVCi3Ek=";
+
+  # Disabled test that does not work well in an isolated environment
+  checkFlags = [
+    "--skip=run_compilation_success"
+    "--skip=run_test_success"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/rustlings --suffix PATH : ${
+      lib.makeBinPath [
+        cargo
+        rustc
+        clippy
+      ]
+    }
+  '';
+
+  meta = {
+    description = "Explore the Rust programming language and learn more about it while doing exercises";
+    homepage = "https://rustlings.cool/";
+    changelog = "https://github.com/rust-lang/rustlings/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+    mainProgram = "rustlings";
+  };
+}
