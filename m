From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlterm: Make it more intuitive to disable mlimgloader
Date: Mon, 03 Jun 2024 15:43:57 +0000
Message-ID: <316949.patch.2b79de3881aa@nixpkgs.nixlore.dev>
In-Reply-To: <316949@nixpkgs.nixlore.dev>
References: <316949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316949/commits/2b79de3881aa9da900dc2214d1c3b86faf6bb673
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/mlterm/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 28f027401bd7..3568b43432be 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -52,8 +52,9 @@
   mlcc = true;
   mlterm-menu = true;
   # Note that according to upstream's ./configure script, to disable
-  # mlimgloader you have to disable _all_ tools. See:
-  # https://github.com/arakiken/mlterm/issues/69
+  # mlimgloader you have to --disable-image, See:
+  # https://github.com/arakiken/mlterm/issues/69 and see also the
+  # `enableFeatures.image` flag.
   mlimgloader = true;
   registobmp = true;
   mlfc = true;
@@ -73,6 +74,8 @@
   bidi = true;
   # Open Type layout support, (substituting glyphs with opentype fonts)
   otl = true;
+  # See comment above for enableTools.mlimgloader
+  image = enableTools.mlimgloader;
 }
 # Configure the Exec directive in the generated .desktop file
 , desktopBinary ? (
