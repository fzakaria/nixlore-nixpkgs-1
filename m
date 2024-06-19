From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Apply suggestions from code review
Date: Wed, 19 Jun 2024 21:00:07 +0000
Message-ID: <321113.patch.f5d450625576@nixpkgs.nixlore.dev>
In-Reply-To: <321113@nixpkgs.nixlore.dev>
References: <321113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321113/commits/f5d450625576589e184f7127f2801c3fbf9ac80d
X-GitHub-Login: confusedalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/talecast/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/talecast/package.nix b/pkgs/by-name/ta/talecast/package.nix
index 0d142297fefd..fed102fea9a2 100644
--- a/pkgs/by-name/ta/talecast/package.nix
+++ b/pkgs/by-name/ta/talecast/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchCrate,
+  darwin,
   rustPlatform,
   pkg-config,
   openssl,
@@ -21,7 +22,9 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-mIzrYlAqHYrK2bb/ZUzqIwhPJKcTQpNpqijpEuwLc5A=";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+
+  buildInputs = [ openssl ]
+    + lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
 
   passthru = {
     updateScript = nix-update-script { };
