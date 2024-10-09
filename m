From: "CrackTC" <chenrke369@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] android-studio: fix wayland support
Date: Wed, 09 Oct 2024 13:46:15 +0000
Message-ID: <347494.patch.1d65d94ef333@nixpkgs.nixlore.dev>
In-Reply-To: <347494@nixpkgs.nixlore.dev>
References: <347494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347494/commits/1d65d94ef333c5fd2bddbc225fad74f4d52588a4
X-GitHub-Login: CrackTC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 758552ce028e..c4fa27f9042f 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -60,6 +60,7 @@
 , usbutils
 , which
 , runCommand
+, wayland
 , xkeyboard_config
 , xorg
 , zlib
@@ -176,6 +177,9 @@ let
           # For GTKLookAndFeel
           gtk2
           glib
+
+          # For wayland support
+          wayland
         ]}"
 
       # AS launches LLDBFrontend with a custom LD_LIBRARY_PATH
