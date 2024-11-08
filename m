From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/40] git-series: remove curl dependency
Date: Fri, 08 Nov 2024 05:11:32 +0000
Message-ID: <354399.patch.3321b9fb3b6c@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/3321b9fb3b6c5b26b3af8f4a63b4b033639dcefc
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version doesn't depend on curl-sys anymore.
---
 pkgs/by-name/gi/git-series/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git-series/package.nix b/pkgs/by-name/gi/git-series/package.nix
index 86277614bc4c..808e7192ebbb 100644
--- a/pkgs/by-name/gi/git-series/package.nix
+++ b/pkgs/by-name/gi/git-series/package.nix
@@ -3,8 +3,6 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  stdenv,
-  curl,
   installShellFiles,
   libgit2,
   libssh2,
@@ -28,14 +26,14 @@ rustPlatform.buildRustPackage {
   nativeBuildInputs = [
     pkg-config
     installShellFiles
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ curl ];
+  ];
 
   buildInputs = [
     libgit2
     libssh2
     openssl
     zlib
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ curl ];
+  ];
 
   env = {
     LIBGIT2_SYS_USE_PKG_CONFIG = true;
