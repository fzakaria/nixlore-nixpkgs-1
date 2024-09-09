From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-autopair: 1.0 -> 1.0-unstable-2024-07-14
Date: Mon, 09 Sep 2024 11:00:22 +0000
Message-ID: <340743.patch.626f609212e2@nixpkgs.nixlore.dev>
In-Reply-To: <340743@nixpkgs.nixlore.dev>
References: <340743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340743/commits/626f609212e2667b28c6452dc61a6d971f9238b6
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-autopair/default.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-autopair/default.nix b/pkgs/shells/zsh/zsh-autopair/default.nix
index e950eadbcf40..8b0cfd6ed523 100644
--- a/pkgs/shells/zsh/zsh-autopair/default.nix
+++ b/pkgs/shells/zsh/zsh-autopair/default.nix
@@ -1,18 +1,20 @@
-{ stdenv, lib, fetchFromGitHub }:
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+}:
 
 stdenv.mkDerivation rec {
   pname = "zsh-autopair";
-  version = "1.0";
+  version = "1.0-unstable-2024-07-14";
 
   src = fetchFromGitHub {
     owner = "hlissner";
     repo = "zsh-autopair";
-    rev = "v${version}";
-    sha256 = "1h0vm2dgrmb8i2pvsgis3lshc5b0ad846836m62y8h3rdb3zmpy1";
+    rev = "449a7c3d095bc8f3d78cf37b9549f8bb4c383f3d";
+    hash = "sha256-3zvOgIi+q7+sTXrT+r/4v98qjeiEL4Wh64rxBYnwJvQ=";
   };
 
-  strictDeps = true;
-
   installPhase = ''
     install -D autopair.zsh $out/share/zsh/${pname}/autopair.zsh
   '';
@@ -21,7 +23,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/hlissner/zsh-autopair";
     description = "Plugin that auto-closes, deletes and skips over matching delimiters in zsh intelligently";
     license = licenses.mit;
-    maintainers = with maintainers; [ _0qq ];
+    maintainers = with maintainers; [
+      _0qq
+      DataHearth
+    ];
     platforms = platforms.all;
   };
 }
