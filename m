From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] podman-desktop: remove xcrun dependency
Date: Sun, 22 Sep 2024 04:45:00 +0000
Message-ID: <343648.patch.af71af6e870e@nixpkgs.nixlore.dev>
In-Reply-To: <343648@nixpkgs.nixlore.dev>
References: <343648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343648/commits/af71af6e870edc17b7ecd31761d8808fa75afcd8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/podman-desktop/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
index 834199011490..8b27d6323d4a 100644
--- a/pkgs/applications/virtualization/podman-desktop/default.nix
+++ b/pkgs/applications/virtualization/podman-desktop/default.nix
@@ -7,7 +7,6 @@
 , nodejs
 , pnpm
 , makeDesktopItem
-, xcbuild
 , autoSignDarwinBinariesHook
 , nix-update-script
 }:
@@ -51,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     copyDesktopItems
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    xcbuild.xcrun
     autoSignDarwinBinariesHook
   ];
 
