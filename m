From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdcc: add reminder to remove .PHONY patch with next release
Date: Fri, 02 May 2025 03:41:00 +0000
Message-ID: <403523.patch.313fbbd10157@nixpkgs.nixlore.dev>
In-Reply-To: <403523@nixpkgs.nixlore.dev>
References: <403523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403523/commits/313fbbd101578311789276203cba0cbe044bdd2d
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdcc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sd/sdcc/package.nix b/pkgs/by-name/sd/sdcc/package.nix
index 82df34e70a2d..d8361e04a744 100644
--- a/pkgs/by-name/sd/sdcc/package.nix
+++ b/pkgs/by-name/sd/sdcc/package.nix
@@ -68,8 +68,15 @@ stdenv.mkDerivation (finalAttrs: {
   # filesystem), the INSTALL file keeps the `install` target in the ucsim
   # directory from running. Nothing else creates the `man` output, causing the
   # entire build to fail.
+  #
+  # TODO: remove this when updating to the next release - it's been fixed in
+  # upstream sdcc r15384 <https://sourceforge.net/p/sdcc/code/15384/>.
 
   postPatch = ''
+    if grep -q '\.PHONY:.*install' sim/ucsim/Makefile.in; then
+      echo 'Upstream has added `.PHONY: install` rule; must remove `postPatch` from the Nix file.' >&2
+      exit 1
+    fi
     echo '.PHONY: install' >> sim/ucsim/Makefile.in
   '';
 
