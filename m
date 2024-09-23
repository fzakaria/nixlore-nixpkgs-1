From: "alexyao2015" <33379584+alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimage-run: Add libsecret for bitwarden
Date: Mon, 23 Sep 2024 01:44:06 +0000
Message-ID: <343845.patch.8658b1b6481b@nixpkgs.nixlore.dev>
In-Reply-To: <343845@nixpkgs.nixlore.dev>
References: <343845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343845/commits/8658b1b6481baa7eda843cfd6d48d65327d3330d
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously running the Bitwarden AppImage would error.
This adds libsecret which resolves the error and allows the
Bitwarden AppImage to function normally.
---
 pkgs/build-support/appimage/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 6451feeabe3c..a6b08042db99 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -205,6 +205,8 @@ rec {
       at-spi2-core
       pciutils # for FreeCAD
       pipewire # immersed-vr wayland support
+
+      libsecret # For bitwarden
     ];
   };
 }
