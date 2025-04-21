From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] readline: Fix MinGW Build
Date: Mon, 21 Apr 2025 17:22:31 +0000
Message-ID: <400569.patch.177e7d4a786b@nixpkgs.nixlore.dev>
In-Reply-To: <400569@nixpkgs.nixlore.dev>
References: <400569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400569/commits/177e7d4a786bfbdc748c1a93e0576988ac2e2f26
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to cross-compile Nix itself, among other things. The need
for change I assume stems from toolchains / newer versions of C becoming
more strict.
---
 pkgs/development/libraries/readline/8.2.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/readline/8.2.nix b/pkgs/development/libraries/readline/8.2.nix
index b7663a066ee6..40dd19969edd 100644
--- a/pkgs/development/libraries/readline/8.2.nix
+++ b/pkgs/development/libraries/readline/8.2.nix
@@ -79,6 +79,14 @@ stdenv.mkDerivation rec {
       })
     ];
 
+  # Make mingw-w64 provide a dummy alarm() function
+  #
+  # Method borrowed from
+  # https://github.com/msys2/MINGW-packages/commit/35830ab27e5ed35c2a8d486961ab607109f5af50
+  #
+  # `null` is used to avoid mass rebuild, will fix on staging.
+  CFLAGS = if !stdenv.hostPlatform.isMinGW then null else "-D__USE_MINGW_ALARM -D_POSIX";
+
   # This install error is caused by a very old libtool. We can't autoreconfHook this package,
   # so this is the best we've got!
   postInstall = lib.optionalString stdenv.hostPlatform.isOpenBSD ''
