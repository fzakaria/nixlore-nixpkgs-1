From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Plasticity: Fix EGL
Date: Sat, 07 Dec 2024 15:05:27 +0000
Message-ID: <362839.patch.82ca98b3f6c0@nixpkgs.nixlore.dev>
In-Reply-To: <362839@nixpkgs.nixlore.dev>
References: <362839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362839/commits/82ca98b3f6c02176a0fd7ad172d3aeac9d10b9fc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9efa9ce516b3c94ccec439a7b4a156be015b26d5)
---
 pkgs/by-name/pl/plasticity/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index cc17a083f913..9cd158f0b339 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -111,9 +111,8 @@ installPhase = ''
 '';
 
   #--use-gl=egl for it to use hardware rendering it seems. Otherwise there are terrible framerates
-  postInstall = ''
-    substituteInPlace share/applications/Plasticity.desktop \
-      --replace-fail 'Exec=Plasticity %U' "Exec=Plasticity --use-gl=egl %U"
+  preFixup = ''
+    gappsWrapperArgs+=(--add-flags "--use-gl=egl")
   '';
 
   meta = with lib; {
