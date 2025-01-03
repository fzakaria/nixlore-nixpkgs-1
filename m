From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hmmer: enable aarch64 support
Date: Fri, 03 Jan 2025 04:58:27 +0000
Message-ID: <370495.patch.51deb46482e3@nixpkgs.nixlore.dev>
In-Reply-To: <370495@nixpkgs.nixlore.dev>
References: <370495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370495/commits/51deb46482e312afb92504791fa1092bfa0645ee
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmer supports aarch64 since v3.4
---
 pkgs/by-name/hm/hmmer/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/hm/hmmer/package.nix b/pkgs/by-name/hm/hmmer/package.nix
index 81d0cdb1ec81..9a3d0a364082 100644
--- a/pkgs/by-name/hm/hmmer/package.nix
+++ b/pkgs/by-name/hm/hmmer/package.nix
@@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/EddyRivasLab/hmmer/blob/hmmer-${version}/release-notes/RELEASE-${version}.md";
     license = licenses.gpl3;
     maintainers = [ maintainers.iimog ];
-    # at least SSE is *required*
-    platforms = platforms.x86_64;
+    platforms = lib.platforms.unix;
   };
 }
