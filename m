From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ente-auth: use postPatch instead of overriding patchPhase
Date: Thu, 19 Dec 2024 11:56:51 +0000
Message-ID: <366513.patch.f8a4a60d6e03@nixpkgs.nixlore.dev>
In-Reply-To: <366513@nixpkgs.nixlore.dev>
References: <366513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366513/commits/f8a4a60d6e0300825408f96ffb74c4c4d04b363c
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 81228dbad1250bcee4ac750391e6c0250c1e13ea)
---
 pkgs/by-name/en/ente-auth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index f0c21d7aad87..3846e0f4d106 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -32,7 +32,7 @@ flutter324.buildFlutterApplication rec {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  patchPhase = ''
+  postPatch = ''
     rmdir assets/simple-icons
     ln -s ${simple-icons} assets/simple-icons
   '';
