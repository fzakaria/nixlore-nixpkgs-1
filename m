From: =?utf-8?q?Misty_De_M=C3=A9o?= <misty@axo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-dist: 0.23.0 -> 0.27.1
Date: Tue, 07 Jan 2025 19:01:34 +0000
Message-ID: <371886.patch.e02c41005897@nixpkgs.nixlore.dev>
In-Reply-To: <371886@nixpkgs.nixlore.dev>
References: <371886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371886/commits/e02c41005897a28fab262d9150ff4245c7c7a725
X-GitHub-Login: mistydemeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-dist/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-dist/package.nix b/pkgs/by-name/ca/cargo-dist/package.nix
index 5d8a41b16ec7..af1d8695f0a6 100644
--- a/pkgs/by-name/ca/cargo-dist/package.nix
+++ b/pkgs/by-name/ca/cargo-dist/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-dist";
-  version = "0.23.0";
+  version = "0.27.1";
 
   src = fetchFromGitHub {
     owner = "axodotdev";
     repo = "cargo-dist";
     rev = "v${version}";
-    hash = "sha256-R6uTuU+U9fAUx7JP2QD+mTaoSipuaOlqPiiPdXqgfhw=";
+    hash = "sha256-bMEJJk3tTcIQsu5CpXC71Rs6bvwCG8HI64YHpUAfzM4=";
   };
 
-  cargoHash = "sha256-Hx3xo4PVObtSk68pUIqCbploKN7AxbRD36uOl/QaVkM=";
+  cargoHash = "sha256-lVYYmKAMiecu7U3JmBQoQbDT1OmlisMjDC5vG9CrM9g=";
 
   nativeBuildInputs = [
     pkg-config
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage rec {
 
   # remove tests that require internet access
   postPatch = ''
-    rm cargo-dist/tests/integration-tests.rs
+    rm cargo-dist/tests/cli-tests.rs cargo-dist/tests/integration-tests.rs
   '';
 
   passthru.updateScript = nix-update-script { };
