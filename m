From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sqlite-interactive: fix `readline` autodetection
Date: Thu, 03 Jul 2025 20:59:09 +0000
Message-ID: <422214.patch.77e862f95c38@nixpkgs.nixlore.dev>
In-Reply-To: <422214@nixpkgs.nixlore.dev>
References: <422214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422214/commits/77e862f95c388cd04c603d0c22c8496a44acfb71
X-GitHub-Login: jason-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: https://github.com/NixOS/nixpkgs/issues/421157
---
 pkgs/development/libraries/sqlite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index bd98b5bd89fb..4fae7f1b1a01 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -80,6 +80,8 @@ stdenv.mkDerivation rec {
       "--libdir=${placeholder "out"}/lib"
     ]
     ++ lib.optional (!interactive) "--disable-readline"
+    # autosetup only looks up readline.h in predefined set of directories.
+    ++ lib.optional interactive "--with-readline-header=${lib.getDev readline}/include/readline/readline.h"
     ++ lib.optional (stdenv.hostPlatform.isStatic) "--disable-shared";
 
   env.NIX_CFLAGS_COMPILE = toString [
