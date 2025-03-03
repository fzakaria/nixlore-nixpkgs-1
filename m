From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passage: add getopt to PATH
Date: Mon, 03 Mar 2025 21:56:47 +0000
Message-ID: <386850.patch.729ab87bd580@nixpkgs.nixlore.dev>
In-Reply-To: <386850@nixpkgs.nixlore.dev>
References: <386850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386850/commits/729ab87bd5804e8ccc9a84f22fafcfb976115b0f
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an issue where passage will hang indefinitely when being
called without having getopt in PATH, producing following error message:

/nix/store/xxx/bin/.passage-wrapped: line 300: getopt: command not found
---
 pkgs/by-name/pa/passage/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
index 9971511b5701..eafb6651d1c0 100644
--- a/pkgs/by-name/pa/passage/package.nix
+++ b/pkgs/by-name/pa/passage/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     age
     coreutils
     findutils
+    getopt
     git
     gnugrep
     gnused
