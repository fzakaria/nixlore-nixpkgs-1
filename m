From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mate.eom: Apply hack for GCC symlink changes
Date: Wed, 12 Mar 2025 13:35:22 +0000
Message-ID: <389225.patch.165e81ebf7df@nixpkgs.nixlore.dev>
In-Reply-To: <389225@nixpkgs.nixlore.dev>
References: <389225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389225/commits/165e81ebf7df4031627e9efd0a1343cf8dd1d91e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... before 2b21c29f9a5520c5 lands master.
---
 pkgs/desktops/mate/eom/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/desktops/mate/eom/default.nix b/pkgs/desktops/mate/eom/default.nix
index 01566f483a6b..6f680692aa97 100644
--- a/pkgs/desktops/mate/eom/default.nix
+++ b/pkgs/desktops/mate/eom/default.nix
@@ -50,6 +50,12 @@ stdenv.mkDerivation rec {
     hicolor-icon-theme
   ];
 
+  # FIXME: ugly hack for https://github.com/NixOS/nixpkgs/pull/389009
+  postConfigure = ''
+    substituteInPlace libtool \
+      --replace-warn 'for search_ext in .la $std_shrext .so .a' 'for search_ext in $std_shrext .so .a'
+  '';
+
   enableParallelBuilding = true;
 
   passthru.updateScript = mateUpdateScript { inherit pname; };
