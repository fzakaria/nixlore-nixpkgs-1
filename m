From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wcslib: fix noBrokenSymlinks
Date: Sat, 08 Feb 2025 23:37:24 +0000
Message-ID: <380492.patch.914f4e549a2a@nixpkgs.nixlore.dev>
In-Reply-To: <380492@nixpkgs.nixlore.dev>
References: <380492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380492/commits/914f4e549a2ab540d8449e45f2dd8958e4ef46f2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wc/wcslib/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/wc/wcslib/package.nix b/pkgs/by-name/wc/wcslib/package.nix
index 95bb428218ca..d4f7dafa7bcf 100644
--- a/pkgs/by-name/wc/wcslib/package.nix
+++ b/pkgs/by-name/wc/wcslib/package.nix
@@ -23,6 +23,15 @@ stdenv.mkDerivation rec {
     "man"
   ];
 
+  # DOCDIR is set to the path $out/share/doc/wcslib, and DOCLINK points
+  # to the same location.
+  # `$(LN_S) $(notdir $(DOCDIR)) $(DOCLINK)` effectively running:
+  # `ln -s wcslib $out/share/doc/wcslib`
+  # This produces a broken link because the target location already exists
+  postInstall = ''
+    rm $out/share/doc/wcslib/wcslib
+  '';
+
   meta = {
     homepage = "https://www.atnf.csiro.au/people/mcalabre/WCS/";
     description = "World Coordinate System library for astronomy";
