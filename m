From: "renesat" <self@renesat.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ouch: 0.5.1 -> 0.6.0
Date: Sun, 20 Apr 2025 20:26:29 +0000
Message-ID: <400384.patch.1e0940bf3937@nixpkgs.nixlore.dev>
In-Reply-To: <400384@nixpkgs.nixlore.dev>
References: <400384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400384/commits/1e0940bf3937af555a1ead45b7bd4a395c9b364c
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/ouch/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
index 86267edd9f50..67c396ed018c 100644
--- a/pkgs/by-name/ou/ouch/package.nix
+++ b/pkgs/by-name/ou/ouch/package.nix
@@ -8,25 +8,27 @@
   xz,
   zlib,
   zstd,
+  git,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "ouch";
-  version = "0.5.1";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "ouch-org";
     repo = "ouch";
     rev = version;
-    hash = "sha256-WO1fetu39fcLGcrbzFh+toHpnyxWuDVHtmjuH203hzQ=";
+    hash = "sha256-rwoda/qDBQCSt2ZR40P4r4suohufp/rmjd+SenrC2Ag=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-LBigtb8kYAgPb4X+L0a/mzPLPEUk5aEHigZuI4Y8N+k=";
+  cargoHash = "sha256-yukwNx0CwVJV5RIXCVxQdjUjgmd4YtKITzzR1NAKZiY=";
 
   nativeBuildInputs = [
     installShellFiles
     pkg-config
+    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
@@ -38,6 +40,10 @@ rustPlatform.buildRustPackage rec {
 
   buildFeatures = [ "zstd/pkg-config" ];
 
+  nativeCheckInputs = [
+    git
+  ];
+
   preCheck = ''
     substituteInPlace tests/ui.rs \
       --replace 'format!(r"/private{path}")' 'path.to_string()'
