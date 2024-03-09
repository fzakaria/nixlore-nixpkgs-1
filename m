From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] catppuccin-kde: Add missing unzip build dependency
Date: Sat, 09 Mar 2024 14:23:04 +0000
Message-ID: <294507.patch.6d2940cf8ec0@nixpkgs.nixlore.dev>
In-Reply-To: <294507@nixpkgs.nixlore.dev>
References: <294507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294507/commits/6d2940cf8ec0ed4b2303c68c48a926de9614af68
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/catppuccin-kde/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
index a646cde27126..e8427a2fdd07 100644
--- a/pkgs/data/themes/catppuccin-kde/default.nix
+++ b/pkgs/data/themes/catppuccin-kde/default.nix
@@ -5,6 +5,7 @@
 , writeShellApplication
 , lightly-plasma
 , gnutar
+, unzip
 , flavour ? "frappe"
 , accent ? "blue"
 , winDecStyle ? "modern"
@@ -61,6 +62,8 @@ stdenvNoCC.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    unzip
+
     # Stub out tools for interactivity.
     (writeShellApplication { name = "sleep"; text = ""; })
     (writeShellApplication { name = "clear"; text = ""; })
