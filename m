From: "David Flatz" <david@upcs.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutt: Add zlib to buildInputs
Date: Fri, 28 Feb 2025 16:29:04 +0000
Message-ID: <385835.patch.75403c4e2316@nixpkgs.nixlore.dev>
In-Reply-To: <385835@nixpkgs.nixlore.dev>
References: <385835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385835/commits/75403c4e2316308067b153bb294b891adb0ccdd2
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables the usage of $imap_deflate[1].

[1] http://www.mutt.org/doc/manual/#imap-deflate
---
 pkgs/by-name/mu/mutt/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mutt/package.nix b/pkgs/by-name/mu/mutt/package.nix
index 69a4c2fbca06..0f47ad426674 100644
--- a/pkgs/by-name/mu/mutt/package.nix
+++ b/pkgs/by-name/mu/mutt/package.nix
@@ -12,6 +12,7 @@
   gnupg,
   gpgme,
   libkrb5,
+  zlib,
   headerCache ? true,
   sslSupport ? true,
   saslSupport ? true,
@@ -61,7 +62,10 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs =
-    [ ncurses ]
+    [
+      ncurses
+      zlib
+    ]
     ++ lib.optional headerCache gdbm
     ++ lib.optional sslSupport openssl
     ++ lib.optional gssSupport libkrb5
