From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/plasma6: enable GTK icon cache
Date: Fri, 11 Dec 2026 19:31:14 +0000
Message-ID: <600971.patch.af42c1a477ab@nixpkgs.nixlore.dev>
In-Reply-To: <600971@nixpkgs.nixlore.dev>
References: <600971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600971/commits/af42c1a477ab89e9293d733b3fe09da04f245384
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

F A S T
---
 nixos/modules/services/desktop-managers/plasma6.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 81a9f87f4b2c..f2a0090563d0 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -248,6 +248,9 @@ in
     # Enable GTK applications to load SVG icons
     programs.gdk-pixbuf.modulePackages = [ pkgs.librsvg ];
 
+    # Cache icon themes for better performance
+    gtk.iconCache.enable = true;
+
     fonts.packages = [
       cfg.notoPackage
       pkgs.hack-font
