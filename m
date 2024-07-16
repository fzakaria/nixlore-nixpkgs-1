From: =?utf-8?q?=E2=9D=84=EF=B8=8F?= <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unhide: order attributes by phases order
Date: Tue, 16 Jul 2024 04:58:32 +0000
Message-ID: <327557.patch.2db866dfa5e3@nixpkgs.nixlore.dev>
In-Reply-To: <327557@nixpkgs.nixlore.dev>
References: <327557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327557/commits/2db866dfa5e3a08770844b88fa9a7bf83b1c5177
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unhide/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unhide/package.nix b/pkgs/by-name/un/unhide/package.nix
index 0cc2084ed78a..e6dd2c8ec8aa 100755
--- a/pkgs/by-name/un/unhide/package.nix
+++ b/pkgs/by-name/un/unhide/package.nix
@@ -33,6 +33,10 @@ stdenv.mkDerivation rec {
     cp ${makefile} Makefile
   '';
 
+  dontConfigure = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -48,10 +52,6 @@ stdenv.mkDerivation rec {
     psmisc
   ];
 
-  dontConfigure = true;
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
   meta = {
     description = "Forensic tool to find hidden processes and TCP/UDP ports by rootkits/LKMs";
     homepage = "https://github.com/YJesus/Unhide";
