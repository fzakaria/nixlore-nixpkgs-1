From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/42] odamex: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:51 +0000
Message-ID: <579597.patch.26c7c5902193@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/26c7c5902193ffc4329c2172f307227ce155d579
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091951.FJut3TwFWldN24XxHgsrTvl1If2oAfuzmrHNl0P2hEs@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/od/odamex/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index 7d1a2d0689f2..beb54b21529a 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -134,6 +134,9 @@ stdenv.mkDerivation (finalAttrs: {
                 $out/share/icons/hicolor/"$size"x"$size"/apps/"$name".png
             done
           done
+
+          install -Dm644 ../packaging/linux/net.odamex.Odamex.metainfo.xml -t $out/share/metainfo
+          install -Dm644 ../packaging/linux/net.odamex.Odamex.releases.xml -t $out/share/metainfo/releases
         ''
     }
 
