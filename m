From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cert-viewer: use build-time version to generate manpage
Date: Wed, 24 Apr 2024 19:29:10 +0000
Message-ID: <306620.patch.ed956af78c66@nixpkgs.nixlore.dev>
In-Reply-To: <306620@nixpkgs.nixlore.dev>
References: <306620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306620/commits/ed956af78c66f5b5527883530afc81b1e5eaeef5
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cert-viewer/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cert-viewer/package.nix b/pkgs/by-name/ce/cert-viewer/package.nix
index 806758f03aef..fdc6e4d9909b 100644
--- a/pkgs/by-name/ce/cert-viewer/package.nix
+++ b/pkgs/by-name/ce/cert-viewer/package.nix
@@ -21,8 +21,11 @@ buildGoModule rec {
     installShellFiles
   ];
 
+  postBuild = ''
+    go run . --help-man > cert-viewer.1
+  '';
+
   postInstall = ''
-    $out/bin/cert-viewer --help-man > cert-viewer.1
     installManPage cert-viewer.1
   '';
 
