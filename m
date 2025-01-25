From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] epson-escpr2: fix gcc14 compilation
Date: Sat, 25 Jan 2025 00:51:36 +0000
Message-ID: <376555.patch.32a1a3f3cd6c@nixpkgs.nixlore.dev>
In-Reply-To: <376555@nixpkgs.nixlore.dev>
References: <376555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376555/commits/32a1a3f3cd6ce39ea84da24593f4fb9e8af5672a
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply AUR patch on escpr2 source to add function declarations

(cherry picked from commit e6269eaa81d746b220c20265df39c3037ac61e2f)
---
 pkgs/by-name/ep/epson-escpr2/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ep/epson-escpr2/package.nix b/pkgs/by-name/ep/epson-escpr2/package.nix
index d08cada43628..91db9ed6f5be 100644
--- a/pkgs/by-name/ep/epson-escpr2/package.nix
+++ b/pkgs/by-name/ep/epson-escpr2/package.nix
@@ -37,6 +37,15 @@ stdenv.mkDerivation rec {
     cpio
   ];
 
+  patches = [
+    # Fixes "implicit declaration of function" errors
+    # source of patch: https://aur.archlinux.org/packages/epson-inkjet-printer-escpr2
+    (fetchurl {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/bug_x86_64.patch?h=epson-inkjet-printer-escpr2";
+      sha256 = "sha256-G6/3oj25FUT+xv9aJ7qP5PBZWLfy+V8MCHUYucDhtzM=";
+    })
+  ];
+
   configureFlags = [
     "--with-cupsfilterdir=${builtins.placeholder "out"}/lib/cups/filter"
     "--with-cupsppddir=${builtins.placeholder "out"}/share/cups/model"
