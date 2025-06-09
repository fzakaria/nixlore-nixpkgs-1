From: "Savchenko Dmitriy" <apicalium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Enforced ffmpeg runtime dependency
Date: Mon, 09 Jun 2025 10:49:33 +0000
Message-ID: <415260.patch.4528f97deb61@nixpkgs.nixlore.dev>
In-Reply-To: <415260@nixpkgs.nixlore.dev>
References: <415260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415260/commits/4528f97deb616aed2910bd02953472fcda9f91de
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pencil2d/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pe/pencil2d/package.nix b/pkgs/by-name/pe/pencil2d/package.nix
index 653f2e21ca47..cb5b7b34374d 100644
--- a/pkgs/by-name/pe/pencil2d/package.nix
+++ b/pkgs/by-name/pe/pencil2d/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [ ./git-inherit.patch ];
+  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ffmpeg_6 ]}" ];
 
   nativeBuildInputs = with qt5; [
     qmake
