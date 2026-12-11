From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] tkman: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:11:39 +0000
Message-ID: <600691.patch.a017089886b3@nixpkgs.nixlore.dev>
In-Reply-To: <600691@nixpkgs.nixlore.dev>
References: <600691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600691/commits/a017089886b35d716cccc2424168b1008ff516bd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkman/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tk/tkman/package.nix b/pkgs/by-name/tk/tkman/package.nix
index c39c1b0fa6fa..045f2f3ea64b 100644
--- a/pkgs/by-name/tk/tkman/package.nix
+++ b/pkgs/by-name/tk/tkman/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchzip,
   fetchpatch,
+  bashNonInteractive,
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
@@ -20,11 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-S4ffz+7zmVy9+isz/8q+FV4wF5Rw2iL1ftY8RsJjRLs=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
   ];
 
+  # Shebang of tkman
+  buildInputs = [ bashNonInteractive ];
+
   patches = [
     (fetchpatch {
       url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/app-text/tkman/files/tkman-CVE-2008-5137.diff?id=dec60bb6900d6ebdaaa6aa1dcb845b30b739f9b5";
