From: "linuxissuper" <m+nix@linuxistcool.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt-panel-profiles: fix paths
Date: Fri, 07 Feb 2025 21:16:14 +0000
Message-ID: <380195.patch.af3198dd1c85@nixpkgs.nixlore.dev>
In-Reply-To: <380195@nixpkgs.nixlore.dev>
References: <380195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380195/commits/af3198dd1c85f7bfde40abf92c1b2dfe3a70a13e
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adjust out paths so the bin and .desktop file are found
---
 pkgs/by-name/lx/lxqt-panel-profiles/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
index d87630bddf16..0587b72220cf 100644
--- a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
+++ b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
     substituteInPlace usr/bin/lxqt-panel-profiles \
     --replace-fail "/bin/bash" "${bash}/bin/bash" \
-    --replace-fail "/usr/share/" "$out/usr/share/" \
+    --replace-fail "/usr/share/" "$out/share/" \
     --replace-fail "python3" "${pythonWithPyqt6}/bin/python"
 
     substituteInPlace usr/share/lxqt-panel-profiles/lxqt-panel-profiles.py \
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir $out
-    mv usr $out/usr
+    mv usr/* $out
   '';
 
   meta = {
