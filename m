From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/42] otto-matic: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:53 +0000
Message-ID: <579597.patch.0fd00998d776@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/0fd00998d776d1126878fe85d4f5f4381c64c903
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091953.aIimJT0NpPyLbVktE6qXq1FTuWqXcj1ObjLVH1poNH8@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ot/otto-matic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ot/otto-matic/package.nix b/pkgs/by-name/ot/otto-matic/package.nix
index c2b01940cf4b..65ea7dbef975 100644
--- a/pkgs/by-name/ot/otto-matic/package.nix
+++ b/pkgs/by-name/ot/otto-matic/package.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation {
     wrapProgram $out/bin/OttoMatic --chdir "$out/share/OttoMatic"
     install -Dm644 $src/packaging/io.jor.ottomatic.desktop $out/share/applications/io.jor.ottomatic.desktop
     install -Dm644 $src/packaging/io.jor.ottomatic.png $out/share/icons/hicolor/512x512/apps/io.jor.ottomatic.png
+    install -Dm644 $src/packaging/io.jor.ottomatic.appdata.xml -t $out/share/metainfo
 
     runHook postInstall
   '';
