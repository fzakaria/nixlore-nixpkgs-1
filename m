From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/41] boxbuddy: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:16 +0000
Message-ID: <574150.patch.6dbb44b22d1c@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/6dbb44b22d1cb105c0a47b501e1000cff2889ff9
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/bo/boxbuddy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/boxbuddy/package.nix b/pkgs/by-name/bo/boxbuddy/package.nix
index 2f3da484e832..aef0d1ce23b2 100644
--- a/pkgs/by-name/bo/boxbuddy/package.nix
+++ b/pkgs/by-name/bo/boxbuddy/package.nix
@@ -41,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     cp icons/* ./
     XDG_DATA_HOME=$out/share INSTALL_DIR=$out ./scripts/install.sh
+    install -Dm644 io.github.dvlv.boxbuddyrs.metainfo.xml -t $out/share/metainfo
   '';
 
   preFixup = ''
