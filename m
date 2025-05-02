From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vinegar: fix missing wine binary from PATH
Date: Fri, 02 May 2025 12:48:36 +0000
Message-ID: <403617.patch.ebe9d746a249@nixpkgs.nixlore.dev>
In-Reply-To: <403617@nixpkgs.nixlore.dev>
References: <403617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403617/commits/ebe9d746a2499b7415565a19835475938371c895
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wine64 binary is not available on the latest versions
of wine64 staging, but vinegar still looks for it
---
 pkgs/by-name/vi/vinegar/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 63351c4c8787..f0b229ce690d 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -51,6 +51,10 @@ let
             hash = "sha256-89wnr2rIbyw490hHwckB9g1GKCXm6BERnplfwEUlNOg=";
           })
         ];
+
+        postInstall = ''
+          cp $out/bin/wine $out/bin/wine64
+        '';
       });
 in
 buildGoModule (finalAttrs: {
