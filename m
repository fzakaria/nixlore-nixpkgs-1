From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/42] monero-gui: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:45 +0000
Message-ID: <579597.patch.46df53680f25@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/46df53680f2521f97dcd5d7ec8a38092449358bf
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/mo/monero-gui/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mo/monero-gui/package.nix b/pkgs/by-name/mo/monero-gui/package.nix
index a0da569c426a..7fd0384996c6 100644
--- a/pkgs/by-name/mo/monero-gui/package.nix
+++ b/pkgs/by-name/mo/monero-gui/package.nix
@@ -134,6 +134,11 @@ stdenv.mkDerivation (finalAttrs: {
         $src/images/appicons/$size.png \
         $out/share/icons/hicolor/$size/apps/monero.png
     done;
+
+    install -Dm644 $src/share/org.getmonero.Monero.metainfo.xml -t $out/share/metainfo
+    # the release template line is not valid XML
+    substituteInPlace $out/share/metainfo/org.getmonero.Monero.metainfo.xml \
+      --replace-fail '<release version="<version>" date="<date>"/>' ""
   '';
 
   meta = {
