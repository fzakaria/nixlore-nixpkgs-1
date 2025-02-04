From: "Spy" <spy@cosmics.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] change to fake hash
Date: Tue, 04 Feb 2025 03:27:24 +0000
Message-ID: <379249.patch.52813a32c678@nixpkgs.nixlore.dev>
In-Reply-To: <379249@nixpkgs.nixlore.dev>
References: <379249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379249/commits/52813a32c6785b52129c44ff1cdb6d751906ce8d
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choreo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/choreo/package.nix b/pkgs/by-name/ch/choreo/package.nix
index 079ff78ce224..eee0e2d339ac 100644
--- a/pkgs/by-name/ch/choreo/package.nix
+++ b/pkgs/by-name/ch/choreo/package.nix
@@ -35,18 +35,18 @@ rustPlatform.buildRustPackage rec {
     owner = "SleipnirGroup";
     repo = pname;
     rev = "v${version}";
-    hash = lib.fakeSha256;
+    hash = lib.fakeHash;
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = cargoRoot;
 
   sourceRoot = src.name;
-  cargoHash = lib.fakeSha256;
+  cargoHash = lib.fakeHash;
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
-    hash = lib.fakeSha256;
+    hash = lib.fakeHash;
   };
 
   nativeBuildInputs =
