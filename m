From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] mediamtx: fix build on non-linux platforms
Date: Mon, 23 Dec 2024 22:52:38 +0000
Message-ID: <367765.patch.74adea51a584@nixpkgs.nixlore.dev>
In-Reply-To: <367765@nixpkgs.nixlore.dev>
References: <367765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367765/commits/74adea51a584608f7873d70822db4096d842641a
X-GitHub-Login: Bakan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 81ab58479676079cae07ae2a8bb58961acfabee2)
---
 pkgs/by-name/me/mediamtx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mediamtx/package.nix b/pkgs/by-name/me/mediamtx/package.nix
index f3f4356507c0..ebd2c9f4b3d7 100644
--- a/pkgs/by-name/me/mediamtx/package.nix
+++ b/pkgs/by-name/me/mediamtx/package.nix
@@ -32,7 +32,7 @@ buildGoModule rec {
 
     # disable binary-only rpi camera support
     substituteInPlace internal/staticsources/rpicamera/camera_disabled.go \
-      --replace-fail '!linux || (!arm && !arm64)' 'linux'
+      --replace-fail '!linux || (!arm && !arm64)' 'linux || !linux'
     substituteInPlace internal/staticsources/rpicamera/{component,camera,params_serialize,pipe}.go \
       --replace-fail '(linux && arm) || (linux && arm64)' 'linux && !linux'
     substituteInPlace internal/staticsources/rpicamera/component_32.go \
