From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite-interactive: fix `readline` autodetection
Date: Thu, 03 Jul 2025 20:00:17 +0000
Message-ID: <422190.patch.f3f743a9e174@nixpkgs.nixlore.dev>
In-Reply-To: <422190@nixpkgs.nixlore.dev>
References: <422190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422190/commits/f3f743a9e174a76b1f8c74f958ed2fc539fb5db5
X-GitHub-Login: trofi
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
