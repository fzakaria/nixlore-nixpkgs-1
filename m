From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/42] _86box: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:24 +0000
Message-ID: <579597.patch.b84988007f26@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/b84988007f269b8712b7a58d9709344434fa013b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091924.pOd5sC80go_cgqlTV25tXByZL29CJmsKvL30nFNv_yU@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/_8/_86box/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/_8/_86box/package.nix b/pkgs/by-name/_8/_86box/package.nix
index 9c2af3bc015f..a541d5caadfa 100644
--- a/pkgs/by-name/_8/_86box/package.nix
+++ b/pkgs/by-name/_8/_86box/package.nix
@@ -110,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall =
     lib.optionalString stdenv.hostPlatform.isLinux ''
       install -Dm644 -t $out/share/applications $src/src/unix/assets/net.86box.86Box.desktop
+      install -Dm644 -t $out/share/metainfo $src/src/unix/assets/net.86box.86Box.metainfo.xml
 
       for icon in $src/src/unix/assets/*x*/net.86box.86Box.png; do
         size=$(basename "$(dirname "$icon")")
