From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] ext4magic: add patch to fix segfault
Date: Sun, 25 May 2025 10:01:17 +0000
Message-ID: <410753.patch.7e6409f466b3@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/7e6409f466b35f513b1a96d20f01a1050bb3f3ef
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=854497
(cherry picked from commit 704bda7d2028ecd4206472fb93b04932396b2c89)
---
 pkgs/by-name/ex/ext4magic/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/ext4magic/package.nix b/pkgs/by-name/ex/ext4magic/package.nix
index 0822231ffc36..16942d313983 100644
--- a/pkgs/by-name/ex/ext4magic/package.nix
+++ b/pkgs/by-name/ex/ext4magic/package.nix
@@ -22,9 +22,13 @@ stdenv.mkDerivation rec {
   patches = [
     (fetchpatch {
       url = "https://sourceforge.net/p/ext4magic/tickets/10/attachment/ext4magic-0.3.2-i_dir_acl.patch";
-      sha256 = "1accydd8kigid68yir2fbihm3r3x8ws3iyznp25snkx41w6y6x8c";
+      hash = "sha256-DHXjDQ+kT6uLuPb7ODRHfeRRYVxO5OiRafHFiVrzjKk=";
     })
     ./glibc-fix.patch
+    (fetchpatch {
+      url = "https://salsa.debian.org/pkg-security-team/ext4magic/-/raw/0e52341dbe8681a6e1a59d902e5e33ec13be1cbe/debian/patches/fix-segfault-extent-free.patch";
+      hash = "sha256-MI363/E676E8ZH41k/XnQ2kdWzKAp5uQF/h2FN7X/x8=";
+    })
   ];
 
   buildInputs = [
