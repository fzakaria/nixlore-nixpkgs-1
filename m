From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] nufetch-for-nixos-module: added package nececcary for nixos-module
Date: Wed, 28 May 2025 15:48:40 +0000
Message-ID: <411780.patch.fde18fa7a726@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/fde18fa7a726fad519a40f78e410f0a49c134754
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is nececcary for the module to be installed.

This patch simply changes neofetch's default config directory to
/etc/nufetch.conf rather than the default home based config directory.

This is needed so that the nixos-module can put the system-wide config
file at /etc/nufetch.conf rather than building in the home directory at
the default ~/.config/neofetch/config.conf
---
 .../nu/nufetch-for-nixos-module/package.nix   | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/nu/nufetch-for-nixos-module/package.nix

diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
new file mode 100644
index 000000000000..633a31d0878f
--- /dev/null
+++ b/pkgs/by-name/nu/nufetch-for-nixos-module/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkgs
+}:
+
+let
+  src = fetchFromGitHub {
+    owner = "gignsky";
+    repo = "nufetch";
+    rev = "feature/add-non-flake-files";
+    sha256 = "onoGbqhqSGTHosaVFwFqJEaFPgkgAgtvFhiIjfsw3pQ=";
+  };
+
+  overlay = import "${src}/nix/overlays/neofetch-patch-nixos-module.nix";
+  patchedPkgs = import pkgs.path {
+    inherit (pkgs) system config;
+    overlays = pkgs.overlays or [] ++ [ overlay ];
+  };
+
+  realPkg = import "${src}/default.nix" { pkgs = patchedPkgs; };
+in
+realPkg.overrideAttrs (old: {
+  meta = old.meta // {
+    description = "A patched version of neofetch for the nufetch NixOS module";
+    homepage = "https://github.com/gignsky/nufetch";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ gignsky ];
+  };
+})
