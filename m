From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mvnd: fix eval
Date: Sun, 12 Jan 2025 09:38:14 +0000
Message-ID: <373133.patch.a2b71edd5458@nixpkgs.nixlore.dev>
In-Reply-To: <373133@nixpkgs.nixlore.dev>
References: <373133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373133/commits/a2b71edd54586f87cc714c8771cf73b29dca26fe
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mv/mvnd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mv/mvnd/package.nix b/pkgs/by-name/mv/mvnd/package.nix
index 34b4754ce84d..7e347bafcab7 100644
--- a/pkgs/by-name/mv/mvnd/package.nix
+++ b/pkgs/by-name/mv/mvnd/package.nix
@@ -1,7 +1,7 @@
 {
   darwin,
   fetchFromGitHub,
-  graalvmCEPackages,
+  graalvmPackages,
   installShellFiles,
   lib,
   makeWrapper,
@@ -33,11 +33,11 @@ maven.buildMavenPackage rec {
   };
 
   # need graalvm at build-time for the `native-image` tool
-  mvnJdk = graalvmCEPackages.graalvm-ce;
+  mvnJdk = graalvmPackages.graalvm-ce;
   mvnHash = "sha256-Bx0XSnpHNxNX07uVPc18py9qbnG5b3b7J4vs44ty034=";
 
   nativeBuildInputs = [
-    graalvmCEPackages.graalvm-ce
+    graalvmPackages.graalvm-ce
     installShellFiles
     makeWrapper
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk_11_0.frameworks.Foundation ];
