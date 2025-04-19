From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] rustup: remove unused override, use both curl and openssl
Date: Sat, 19 Apr 2025 10:02:07 +0000
Message-ID: <400028.patch.5562972b27f7@nixpkgs.nixlore.dev>
In-Reply-To: <400028@nixpkgs.nixlore.dev>
References: <400028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400028/commits/5562972b27f7f8b45e34ddf5e636c62bfdafc438
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- the override did nothing to curl
- openssl was implicitly linked against (due to being in curl's
  pkgconfig file)
- and I put openssl before curl, so only it could be overridden
---
 pkgs/development/tools/rust/rustup/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index 9990e931b02b..0ed4ba8d8c63 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -43,7 +43,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs =
     [
-      (curl.override { inherit openssl; })
+      openssl
+      curl
       zlib
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
