From: "Markus Rudy" <webmaster@burgerdev.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidia_x11.persistenced: remove dates from man pages
Date: Thu, 15 May 2025 08:50:57 +0000
Message-ID: <407298.patch.35f0d9e35ed9@nixpkgs.nixlore.dev>
In-Reply-To: <407298@nixpkgs.nixlore.dev>
References: <407298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407298/commits/35f0d9e35ed94dba2845571d4a8c0d2427e454d1
X-GitHub-Login: burgerdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The make target for nvidia-persistenced builds a man page which includes
the current date into the footer, causing irreproducible builds.
Overriding the `date` utility with the `true` utility removes the date
from the footer entirely.

Signed-off-by: Markus Rudy <webmaster@burgerdev.de>
---
 pkgs/os-specific/linux/nvidia-x11/persistenced.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index 30a335238ee7..749dc2acfb27 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ m4 ];
   buildInputs = [ libtirpc ];
 
-  inherit (nvidia_x11) makeFlags;
+  makeFlags = nvidia_x11.makeFlags ++ [ "DATE=true" ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
