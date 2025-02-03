From: "Joshua Tacoma" <joshua.tacoma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] racket: restore output of static lib
Date: Mon, 03 Feb 2025 21:26:36 +0000
Message-ID: <379188.patch.bc8e67ab92c8@nixpkgs.nixlore.dev>
In-Reply-To: <379188@nixpkgs.nixlore.dev>
References: <379188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379188/commits/bc8e67ab92c812dffed7d7924693b952ce708efd
X-GitHub-Login: jtacoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit restores the output of Racket's "CS" runtime implementation
(https://docs.racket-lang.org/inside) as a static library,
libracketcs.a, on Unix-like systems for the 'racket' and
'racket-minimal' packages. The output disappeared about a month ago with
1f9350c3e465c0fc76ad0a195088e883da014601.
---
 pkgs/development/interpreters/racket/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index b5c40f363e3f..11101ade2d4d 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -118,10 +118,10 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optional disableDocs "--disable-docs"
     ++ lib.optionals (!isStatic) [
-      # instead of `--disable-static` that `stdenv` assumes
-      "--disable-libs"
       # "not currently supported" in `configure --help-cs` but still emphasized in README
       "--enable-shared"
+      # Racket builds on unix-like systems do not produce shared libraries, so
+      # do not use '--disable-libs' to disable the production of static libs.
     ]
     ++ lib.optionals isDarwin [
       "--disable-strip"
