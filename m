From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-completion: Remove obsolete patch
Date: Mon, 30 Dec 2024 21:29:13 +0000
Message-ID: <369497.patch.56bf96d5365c@nixpkgs.nixlore.dev>
In-Reply-To: <369497@nixpkgs.nixlore.dev>
References: <369497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369497/commits/56bf96d5365c15957f1233d49b836f3d63488f84
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash-completion/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ba/bash-completion/package.nix b/pkgs/by-name/ba/bash-completion/package.nix
index 435490d47f44..516c5ec79b06 100644
--- a/pkgs/by-name/ba/bash-completion/package.nix
+++ b/pkgs/by-name/ba/bash-completion/package.nix
@@ -62,14 +62,9 @@ stdenv.mkDerivation rec {
       --ignore=test/t/test_screen.py
   '';
 
-  prePatch =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      sed -i -e 's/readlink -f/readlink/g' bash_completion completions/*
-    ''
-    + lib.optionalString stdenv.hostPlatform.isFreeBSD ''
-      # please remove this next release!
-      touch completions/{pkg_delete,freebsd-update,kldload,kldunload,portinstall,portsnap,portupgrade}
-    '';
+  prePatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    sed -i -e 's/readlink -f/readlink/g' bash_completion completions/*
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/scop/bash-completion";
