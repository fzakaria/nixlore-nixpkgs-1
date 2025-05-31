From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libqalculate: Don't overrde patchPhase completely
Date: Sat, 31 May 2025 22:00:34 +0000
Message-ID: <412773.patch.961dda9c6aa0@nixpkgs.nixlore.dev>
In-Reply-To: <412773@nixpkgs.nixlore.dev>
References: <412773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412773/commits/961dda9c6aa099e0900cb109825d4b5daef57cdb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also:

https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/explicit-phases.md
---
 pkgs/by-name/li/libqalculate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libqalculate/package.nix b/pkgs/by-name/li/libqalculate/package.nix
index b150d8b4ae15..e6baedf68b18 100644
--- a/pkgs/by-name/li/libqalculate/package.nix
+++ b/pkgs/by-name/li/libqalculate/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     intltoolize -f
   '';
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace libqalculate/Calculator-plot.cc \
       --replace-fail 'commandline = "gnuplot"' 'commandline = "${gnuplot}/bin/gnuplot"' \
       --replace-fail '"gnuplot - ' '"${gnuplot}/bin/gnuplot - '
