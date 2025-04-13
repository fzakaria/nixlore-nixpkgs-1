From: "Dan Sully" <dsully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-clone: add zlib to build inputs
Date: Sun, 13 Apr 2025 16:08:38 +0000
Message-ID: <398401.patch.39c14792ab54@nixpkgs.nixlore.dev>
In-Reply-To: <398401@nixpkgs.nixlore.dev>
References: <398401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398401/commits/39c14792ab54be0b53db0dfc4aadc1c2c103e142
X-GitHub-Login: dsully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-clone/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-clone/default.nix b/pkgs/development/tools/rust/cargo-clone/default.nix
index 1aad2fdf19b9..73eae241f3fd 100644
--- a/pkgs/development/tools/rust/cargo-clone/default.nix
+++ b/pkgs/development/tools/rust/cargo-clone/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  zlib,
   stdenv,
   CoreServices,
   Security,
@@ -27,7 +28,10 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs =
-    [ openssl ]
+    [
+      openssl
+      zlib
+    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       CoreServices
       Security
