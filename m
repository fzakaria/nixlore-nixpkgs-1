From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] linux-manual: call pre / post hooks
Date: Mon, 10 Feb 2025 19:29:34 +0000
Message-ID: <380978.patch.b26abf80023b@nixpkgs.nixlore.dev>
In-Reply-To: <380978@nixpkgs.nixlore.dev>
References: <380978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380978/commits/b26abf80023b96d4aaf8dbbabee23b915a5538e5
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-manual/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
index 7e822bbf893e..9e7fcb37f90e 100644
--- a/pkgs/by-name/li/linux-manual/package.nix
+++ b/pkgs/by-name/li/linux-manual/package.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     export mandir="$out/share/man/man9"
     mkdir -p "$mandir"
 
@@ -34,6 +36,8 @@ stdenv.mkDerivation {
           | scripts/split-man.pl "$mandir"' kernel-doc
 
     test -f "$mandir/kmalloc.9"
+
+    runHook postInstall
   '';
 
   meta = {
