From: "Sean Link" <sean.link@lightdeckdx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] SDL2: improve mingw support Part of a larger effort to add mingw support for qtmultimedia. ffmpeg will fail to compile without this change.
Date: Mon, 19 Feb 2024 17:21:49 +0000
Message-ID: <289993.patch.ec47ab6e0a3b@nixpkgs.nixlore.dev>
In-Reply-To: <289993@nixpkgs.nixlore.dev>
References: <289993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289993/commits/ec47ab6e0a3b033f3adc48afc03251aeb780ab66
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/SDL2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index 227540c37c7c..b3b3e36fcd33 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -48,7 +48,7 @@
 , OpenGL
 , audiofile
 , libiconv
-, withStatic ? false
+, withStatic ? stdenv.hostPlatform.isMinGW
   # passthru.tests
 , testers
 }:
