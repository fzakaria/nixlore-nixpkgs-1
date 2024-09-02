From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] SDL_compat: remove enableParallelBuilding
Date: Mon, 02 Sep 2024 21:56:43 +0000
Message-ID: <339116.patch.e58ec4ceaeb7@nixpkgs.nixlore.dev>
In-Reply-To: <339116@nixpkgs.nixlore.dev>
References: <339116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339116/commits/e58ec4ceaeb74430dc14bd9b55581942de25c041
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In cmake-based builds, it is the default.
---
 pkgs/by-name/sd/SDL_compat/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
index d9f7c9b17ec4..a35bbbbe8af6 100644
--- a/pkgs/by-name/sd/SDL_compat/package.nix
+++ b/pkgs/by-name/sd/SDL_compat/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation rec {
     ++ optionals stdenv.hostPlatform.isDarwin [ libiconv Cocoa ]
     ++ optionals openglSupport [ libGLU ];
 
-  enableParallelBuilding = true;
 
   inherit (SDL1) setupHook;
 
