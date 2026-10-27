From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/42] nanosaur: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:46 +0000
Message-ID: <579597.patch.9ae83fa2a9d1@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/9ae83fa2a9d1481f5ec2680101c93c648b7ae730
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091946.KXsbIYxODiU4UAQfkBDLTFbHN9-13Bg-TOjvqig6EPU@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/na/nanosaur/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/nanosaur/package.nix b/pkgs/by-name/na/nanosaur/package.nix
index 4f25cc2cae39..e7d639d64d28 100644
--- a/pkgs/by-name/na/nanosaur/package.nix
+++ b/pkgs/by-name/na/nanosaur/package.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation {
     wrapProgram $out/bin/Nanosaur --chdir "$out/share/Nanosaur"
     install -Dm644 $src/packaging/io.jor.nanosaur.desktop $out/share/applications/nanosaur.desktop
     install -Dm644 $src/packaging/io.jor.nanosaur.png -t $out/share/icons/hicolor/512x512/apps
+    install -Dm644 $src/packaging/io.jor.nanosaur.appdata.xml -t $out/share/metainfo
     runHook postInstall
   '';
 
