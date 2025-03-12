From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "mate.eom: Apply hack for GCC symlink changes"
Date: Wed, 12 Mar 2025 15:25:26 +0000
Message-ID: <389262.patch.53915255096e@nixpkgs.nixlore.dev>
In-Reply-To: <389262@nixpkgs.nixlore.dev>
References: <389262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389262/commits/53915255096ecfc60f8f6381c4eac603d92e01c9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 165e81ebf7df4031627e9efd0a1343cf8dd1d91e.

The proper fix is 2b21c29f9a5520c5989204374c43c25be90fecc7.
---
 pkgs/desktops/mate/eom/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/desktops/mate/eom/default.nix b/pkgs/desktops/mate/eom/default.nix
index 6f680692aa97..01566f483a6b 100644
--- a/pkgs/desktops/mate/eom/default.nix
+++ b/pkgs/desktops/mate/eom/default.nix
@@ -50,12 +50,6 @@ stdenv.mkDerivation rec {
     hicolor-icon-theme
   ];
 
-  # FIXME: ugly hack for https://github.com/NixOS/nixpkgs/pull/389009
-  postConfigure = ''
-    substituteInPlace libtool \
-      --replace-warn 'for search_ext in .la $std_shrext .so .a' 'for search_ext in $std_shrext .so .a'
-  '';
-
   enableParallelBuilding = true;
 
   passthru.updateScript = mateUpdateScript { inherit pname; };
