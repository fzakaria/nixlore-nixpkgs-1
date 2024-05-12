From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mako: use `finalAttrs` instead of `rec`
Date: Sun, 12 May 2024 10:47:14 +0000
Message-ID: <311029.patch.fbf94e8b9bca@nixpkgs.nixlore.dev>
In-Reply-To: <311029@nixpkgs.nixlore.dev>
References: <311029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311029/commits/fbf94e8b9bcaf132aa9e53a6a6bb73ad78ce3d1d
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/applications/misc/mako/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/mako/default.nix b/pkgs/applications/misc/mako/default.nix
index 7d48a5c84910..ec649e98eca9 100644
--- a/pkgs/applications/misc/mako/default.nix
+++ b/pkgs/applications/misc/mako/default.nix
@@ -3,14 +3,14 @@
 , wayland, wayland-protocols
 , wrapGAppsHook3 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mako";
   version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "emersion";
-    repo = pname;
-    rev = "v${version}";
+    repo = "mako";
+    rev = "refs/tags/v${finalAttrs.version}";
     sha256 = "sha256-QtYtondP7E5QXLRnmcaOQlAm9fKXctfjxeUFqK6FnnE=";
   };
 
@@ -37,4 +37,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     mainProgram = "mako";
   };
-}
+})
