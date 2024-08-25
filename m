From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blanket: substitute --replace with --replace-fail
Date: Sun, 25 Aug 2024 16:01:54 +0000
Message-ID: <337277.patch.d58200529d26@nixpkgs.nixlore.dev>
In-Reply-To: <337277@nixpkgs.nixlore.dev>
References: <337277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337277/commits/d58200529d26dfb3397df5058675d303f1063f6b
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blanket/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blanket/package.nix b/pkgs/by-name/bl/blanket/package.nix
index 72cb5c8faa65..a89dfeec382f 100644
--- a/pkgs/by-name/bl/blanket/package.nix
+++ b/pkgs/by-name/bl/blanket/package.nix
@@ -53,7 +53,7 @@ python3Packages.buildPythonApplication rec {
   postPatch = ''
     patchShebangs build-aux/meson/postinstall.py
     substituteInPlace build-aux/meson/postinstall.py \
-      --replace gtk-update-icon-cache gtk4-update-icon-cache
+      --replace-fail gtk-update-icon-cache gtk4-update-icon-cache
   '';
 
   dontWrapGApps = true;
