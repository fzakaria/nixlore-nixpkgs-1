From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] SDL_compat: set strictDeps as true
Date: Mon, 02 Sep 2024 21:56:44 +0000
Message-ID: <339116.patch.10c4b2238cb2@nixpkgs.nixlore.dev>
In-Reply-To: <339116@nixpkgs.nixlore.dev>
References: <339116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339116/commits/10c4b2238cb2496d9ceba736a1c0c94dfb1cdca2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_compat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
index a35bbbbe8af6..3da140fb28a7 100644
--- a/pkgs/by-name/sd/SDL_compat/package.nix
+++ b/pkgs/by-name/sd/SDL_compat/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
     ++ optionals stdenv.hostPlatform.isDarwin [ libiconv Cocoa ]
     ++ optionals openglSupport [ libGLU ];
 
+  strictDeps = true;
 
   inherit (SDL1) setupHook;
 
