From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] catppuccin-kde: Add wget stub
Date: Sat, 09 Mar 2024 14:23:05 +0000
Message-ID: <294507.patch.b323efd04330@nixpkgs.nixlore.dev>
In-Reply-To: <294507@nixpkgs.nixlore.dev>
References: <294507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294507/commits/b323efd04330cee92e27ffe2c4208be1656a7020
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/catppuccin-kde/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
index e8427a2fdd07..b9d78e9c06be 100644
--- a/pkgs/data/themes/catppuccin-kde/default.nix
+++ b/pkgs/data/themes/catppuccin-kde/default.nix
@@ -69,6 +69,9 @@ stdenvNoCC.mkDerivation rec {
     (writeShellApplication { name = "clear"; text = ""; })
     (writeShellApplication { name = "lookandfeeltool"; text = ""; })
 
+    # Stub out tools that access the network.
+    (writeShellApplication { name = "wget"; text = "echo 2>&1 'Cannot use wget in the build environment!'; exit 1"; })
+
     # As Plasma is not available in the build environment, do not dynamically
     # install packages.
     #
