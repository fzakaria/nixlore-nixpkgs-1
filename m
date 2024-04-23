From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrap-terminal: fix eval
Date: Tue, 23 Apr 2024 12:53:21 +0000
Message-ID: <306274.patch.0c4ac12c3268@nixpkgs.nixlore.dev>
In-Reply-To: <306274@nixpkgs.nixlore.dev>
References: <306274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306274/commits/0c4ac12c32683c3d9f95cfe3ce047fc87aa7d8b3
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warp-terminal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index fc31cb34d24e..cd69dc6e37cf 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -65,9 +65,9 @@ linux = stdenv.mkDerivation (finalAttrs:  {
     mkdir $out
     cp -r opt usr/* $out
 
-  '' ++ lib.optionalString waylandSupport ''
+  '' + lib.optionalString waylandSupport ''
     wrapProgram $out/bin/warp-terminal --set WARP_ENABLE_WAYLAND 1
-  '' ++ ''
+  '' + ''
     runHook postInstall
   '';
 });
