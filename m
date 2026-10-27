From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/42] monero-gui: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:45 +0000
Message-ID: <579597.patch.51d926e86273@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/51d926e862737f3f66118abf45a7778b112e657d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091945.G-nd6D_P9hbQoB6o941onzRy8cNutY1kajS4U027Kmw@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/mo/monero-gui/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mo/monero-gui/package.nix b/pkgs/by-name/mo/monero-gui/package.nix
index a0da569c426a..c3f5bdd75ebe 100644
--- a/pkgs/by-name/mo/monero-gui/package.nix
+++ b/pkgs/by-name/mo/monero-gui/package.nix
@@ -134,6 +134,11 @@ stdenv.mkDerivation (finalAttrs: {
         $src/images/appicons/$size.png \
         $out/share/icons/hicolor/$size/apps/monero.png
     done;
+
+    install -Dm644 $src/share/org.getmonero.Monero.metainfo.xml -t $out/share/metainfo
+    # remove the release template line, which is not valid XML
+    substituteInPlace $out/share/metainfo/org.getmonero.Monero.metainfo.xml \
+      --replace-fail '<release version="<version>" date="<date>"/>' ""
   '';
 
   meta = {
