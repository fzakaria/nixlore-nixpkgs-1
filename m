From: "Dan Sully" <22371+dsully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-clone: add zlib to build inputs
Date: Sun, 13 Apr 2025 16:00:39 +0000
Message-ID: <398398.patch.c2e7115d60df@nixpkgs.nixlore.dev>
In-Reply-To: <398398@nixpkgs.nixlore.dev>
References: <398398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398398/commits/c2e7115d60df3874f7eb1077a1153be87248ddcb
X-GitHub-Login: dsully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build on Darwin.
---
 pkgs/development/tools/rust/cargo-clone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-clone/default.nix b/pkgs/development/tools/rust/cargo-clone/default.nix
index 1aad2fdf19b9..e9c4a81a90f1 100644
--- a/pkgs/development/tools/rust/cargo-clone/default.nix
+++ b/pkgs/development/tools/rust/cargo-clone/default.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs =
-    [ openssl ]
+    [ openssl zlib ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       CoreServices
       Security
