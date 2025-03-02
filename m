From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] gnome.updateScript: expose canonical attrPath
Date: Sun, 02 Mar 2025 22:04:35 +0000
Message-ID: <386490.patch.f9d05fe6a156@nixpkgs.nixlore.dev>
In-Reply-To: <386490@nixpkgs.nixlore.dev>
References: <386490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386490/commits/f9d05fe6a156b0fbe729e18e9f49dfc85301ac01
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, `update.nix` will discover `libxml2` as `emscriptenPackages.libxml2`.
But since that instantiates a different, and much less common derivation,
it will be erroneously considered a leaf package in topological order of packages.
---
 pkgs/desktops/gnome/update.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/gnome/update.nix b/pkgs/desktops/gnome/update.nix
index d6b92b0e77cc..2500739a22db 100644
--- a/pkgs/desktops/gnome/update.nix
+++ b/pkgs/desktops/gnome/update.nix
@@ -108,4 +108,5 @@ in
   supportedFeatures = [
     "commit"
   ];
+  inherit attrPath;
 }
