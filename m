From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-igitt: fix on Mac
Date: Fri, 06 Sep 2024 23:41:19 +0000
Message-ID: <340220.patch.1e768b6903ea@nixpkgs.nixlore.dev>
In-Reply-To: <340220@nixpkgs.nixlore.dev>
References: <340220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340220/commits/1e768b6903ead463ced282b436cfb7355987d2a5
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-igitt/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-igitt/package.nix b/pkgs/by-name/gi/git-igitt/package.nix
index f44d33f4f4ea..a8c281991686 100644
--- a/pkgs/by-name/gi/git-igitt/package.nix
+++ b/pkgs/by-name/gi/git-igitt/package.nix
@@ -6,6 +6,8 @@
   libgit2,
   oniguruma,
   zlib,
+  stdenv,
+  darwin,
   nix-update-script,
 }:
 
@@ -31,7 +33,7 @@ rustPlatform.buildRustPackage {
     libgit2
     oniguruma
     zlib
-  ];
+  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
 
   env = {
     RUSTONIG_SYSTEM_LIBONIG = true;
