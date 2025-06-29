From: "Kyle Petryszak" <6314611+ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] LycheeSlicer: fix runtime deps
Date: Sun, 29 Jun 2025 15:23:39 +0000
Message-ID: <421025.patch.17dcdfc8f6b1@nixpkgs.nixlore.dev>
In-Reply-To: <421025@nixpkgs.nixlore.dev>
References: <421025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421025/commits/17dcdfc8f6b11f5f2dffbb8154969ce987b44a21
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/LycheeSlicer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/LycheeSlicer/package.nix b/pkgs/by-name/ly/LycheeSlicer/package.nix
index 91012f6450a2..a4af6c2f53d0 100644
--- a/pkgs/by-name/ly/LycheeSlicer/package.nix
+++ b/pkgs/by-name/ly/LycheeSlicer/package.nix
@@ -39,7 +39,7 @@ appimageTools.wrapType2 {
     install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
   '';
 
-  buildInputs = [
+  extraLibraries = [
     xorg.libxshmfence
   ];
 
