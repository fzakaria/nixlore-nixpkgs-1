From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arch-install-scripts: 28 -> 29
Date: Mon, 21 Oct 2024 14:16:28 +0000
Message-ID: <350249.patch.956510c0ee41@nixpkgs.nixlore.dev>
In-Reply-To: <350249@nixpkgs.nixlore.dev>
References: <350249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350249/commits/956510c0ee4168d0db160df8e3db0b0458af097d
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/arch-install-scripts/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/arch-install-scripts/default.nix b/pkgs/tools/misc/arch-install-scripts/default.nix
index a87268309252..307b298a7ebf 100644
--- a/pkgs/tools/misc/arch-install-scripts/default.nix
+++ b/pkgs/tools/misc/arch-install-scripts/default.nix
@@ -1,12 +1,13 @@
 { lib
 , resholve
-, fetchFromGitHub
+, fetchFromGitLab
 , asciidoc
 , bash
 , coreutils
 , gawk
 , gnugrep
 , gnum4
+, gnused
 , pacman
 , util-linux
 , chrootPath ? [
@@ -21,13 +22,14 @@
 
 resholve.mkDerivation rec {
   pname = "arch-install-scripts";
-  version = "28";
+  version = "29";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitLab {
+    domain = "gitlab.archlinux.org";
     owner = "archlinux";
     repo = "arch-install-scripts";
     rev = "v${version}";
-    hash = "sha256-TytCeejhjWYDzWFjGubUl08OrsAQa9fFULoamDfbdDY=";
+    hash = "sha256-XWcZZ+ET3J4dB6M9CdXESf0iQh+2vYxlxoJ6TZ3vFUk=";
   };
 
   nativeBuildInputs = [ asciidoc gnum4 ];
@@ -61,7 +63,7 @@ resholve.mkDerivation rec {
       interpreter = "${bash}/bin/bash";
 
       # packages resholve should resolve executables from
-      inputs = [ coreutils gawk gnugrep pacman util-linux ];
+      inputs = [ coreutils gawk gnugrep gnused pacman util-linux ];
 
       execer = [ "cannot:${pacman}/bin/pacman-key" ];
 
