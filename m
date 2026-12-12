From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dict: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:15:59 +0000
Message-ID: <601095.patch.da430f381a33@nixpkgs.nixlore.dev>
In-Reply-To: <601095@nixpkgs.nixlore.dev>
References: <601095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601095/commits/da430f381a33c1901d9356a89a23574741f0f7a6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dict/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/dict/default.nix b/pkgs/servers/dict/default.nix
index 0deed5dcc609..768544e10441 100644
--- a/pkgs/servers/dict/default.nix
+++ b/pkgs/servers/dict/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   which,
   bison,
   flex,
@@ -25,10 +26,15 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the installed scripts
+    flex # libfl for the yywrap check of AC_PROG_LEX
     libmaa
     zlib
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     bison
     flex
