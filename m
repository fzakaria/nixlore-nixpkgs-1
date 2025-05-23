From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remmina: fix build on macOS runners on GitHub Actions
Date: Fri, 23 May 2025 03:24:57 +0000
Message-ID: <410017.patch.8962aede14ca@nixpkgs.nixlore.dev>
In-Reply-To: <410017@nixpkgs.nixlore.dev>
References: <410017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410017/commits/8962aede14cabf1d64edbe891539f88682ae96b6
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remmina/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/remmina/package.nix b/pkgs/by-name/re/remmina/package.nix
index 64fc46629ded..eadf47a271b9 100644
--- a/pkgs/by-name/re/remmina/package.nix
+++ b/pkgs/by-name/re/remmina/package.nix
@@ -124,6 +124,9 @@ stdenv.mkDerivation (finalAttrs: {
       "-DHAVE_LIBAPPINDICATOR=OFF"
       "-DWITH_CUPS=OFF"
       "-DWITH_ICON_CACHE=OFF"
+      # Don't use system installed Python like on GitHub Actions runners
+      "-DPYTHON_INCLUDE_DIR=${python3}/include/${python3.libPrefix}"
+      "-DPYTHON_LIBRARY=${python3}/lib/libpython${python3.pythonVersion}${stdenv.hostPlatform.extensions.sharedLibrary}"
     ];
 
   dontWrapQtApps = true;
