From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostscript: revert removal of pdf2dsc
Date: Sun, 16 Mar 2025 10:47:53 +0000
Message-ID: <390352.patch.9130f16e0c94@nixpkgs.nixlore.dev>
In-Reply-To: <390352@nixpkgs.nixlore.dev>
References: <390352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390352/commits/9130f16e0c94fe37c78c92768ee3e21a666b4c7a
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This utility is used by auctex for generating previews.
---
 pkgs/by-name/gh/ghostscript/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index 9e0990ba3aab..7973f6446cf1 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -79,6 +79,13 @@ stdenv.mkDerivation rec {
       url = "https://salsa.debian.org/debian/ghostscript/-/raw/01e895fea033cc35054d1b68010de9818fa4a8fc/debian/patches/2010_add_build_timestamp_setting.patch";
       hash = "sha256-XTKkFKzMR2QpcS1YqoxzJnyuGk/l/Y2jdevsmbMtCXA=";
     })
+    # Revert the removal of pdf2dsc. This utility is used by auctex.
+    # TODO: Needs to be removed with the next version bump.
+    (fetchpatch2 {
+      name = "ghostscript-reinstate-pdf2dsc.patch";
+      url = "https://cgit.ghostscript.com/cgi-bin/cgit.cgi/ghostpdl.git/patch/?id=528d324a7968ad89401ebb60dfdb22f9fdfeeb6b";
+      hash = "sha256-PzM6REmA4Rk4FCLHr2FTnghQVlzUwWbcyvFrQ000j04=";
+    })
   ];
 
   outputs = [ "out" "man" "doc" "fonts" ];
