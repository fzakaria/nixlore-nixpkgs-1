From: "Jonathan Conder" <jono.conder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-gtk: fix build with rustc 1.80
Date: Sun, 18 Aug 2024 05:40:29 +0000
Message-ID: <335518.patch.8a95029e8f65@nixpkgs.nixlore.dev>
In-Reply-To: <335518@nixpkgs.nixlore.dev>
References: <335518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335518/commits/8a95029e8f654453ed9664c2b78e127b3a49e670
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-gtk/collect-box.patch | 12 ++++++++++++
 pkgs/by-name/ne/neovim-gtk/package.nix       |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/ne/neovim-gtk/collect-box.patch

diff --git a/pkgs/by-name/ne/neovim-gtk/collect-box.patch b/pkgs/by-name/ne/neovim-gtk/collect-box.patch
new file mode 100644
index 000000000000..0264637e9bb1
--- /dev/null
+++ b/pkgs/by-name/ne/neovim-gtk/collect-box.patch
@@ -0,0 +1,12 @@
+diff -ru a/src/ui.rs b/src/ui.rs
+--- a/src/ui.rs
++++ b/src/ui.rs
+@@ -385,7 +386,7 @@
+                     files_list
+                         .iter()
+                         .map(|f| misc::escape_filename(f))
+-                        .collect::<Box<_>>()
++                        .collect::<Box<[_]>>()
+                         .join(" ")
+                 ));
+             } else {
diff --git a/pkgs/by-name/ne/neovim-gtk/package.nix b/pkgs/by-name/ne/neovim-gtk/package.nix
index eebb980f85cb..7b8504ebe09a 100644
--- a/pkgs/by-name/ne/neovim-gtk/package.nix
+++ b/pkgs/by-name/ne/neovim-gtk/package.nix
@@ -26,6 +26,8 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ gdk-pixbuf gtk4 pango vte-gtk4 ];
 
+  patches = [ ./collect-box.patch ];
+
   postInstall = ''
     make PREFIX=$out install-resources
   '';
