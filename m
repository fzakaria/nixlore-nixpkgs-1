From: "Hernan Cosi" <kodek@eat1337.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] add perl as build input
Date: Thu, 19 Sep 2024 07:21:36 +0000
Message-ID: <342973.patch.a6bb0855a430@nixpkgs.nixlore.dev>
In-Reply-To: <342973@nixpkgs.nixlore.dev>
References: <342973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342973/commits/a6bb0855a430cfbd5b8b39becb801a1333d6785d
X-GitHub-Login: kodek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code2prompt/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code2prompt/package.nix b/pkgs/by-name/co/code2prompt/package.nix
index 461ae04eb00c..2dd2ba911410 100644
--- a/pkgs/by-name/co/code2prompt/package.nix
+++ b/pkgs/by-name/co/code2prompt/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  perl,
   stdenv,
   darwin,
 }:
@@ -28,7 +29,7 @@ rustPlatform.buildRustPackage rec {
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config perl ];
 
   buildInputs =
     [ openssl ]
