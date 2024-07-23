From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chiaki4deck: 1.7.3 -> 1.7.4
Date: Tue, 23 Jul 2024 15:37:39 +0000
Message-ID: <329434.patch.7dd75b835c75@nixpkgs.nixlore.dev>
In-Reply-To: <329434@nixpkgs.nixlore.dev>
References: <329434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329434/commits/7dd75b835c75aa9082119da3edcdc60810c0f280
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/streetpea/chiaki4deck/compare/v1.7.3...v1.7.4
---
 pkgs/games/chiaki4deck/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/games/chiaki4deck/default.nix b/pkgs/games/chiaki4deck/default.nix
index d5995a5b5e35..cd0a8f07d812 100644
--- a/pkgs/games/chiaki4deck/default.nix
+++ b/pkgs/games/chiaki4deck/default.nix
@@ -36,25 +36,16 @@
 
 stdenv.mkDerivation rec {
   pname = "chiaki4deck";
-  version = "1.7.3";
+  version = "1.7.4";
 
   src = fetchFromGitHub {
     owner = "streetpea";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-NiShxa49ZKmK/3q8+PHwy7edwjaqtkOqfhd2ncWK5UQ=";
+    hash = "sha256-9EF+Mm6nZeo3XYH8KO7e22cJ4e9TWUEinhkm+Z213RU=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # Fix build with miniupnpc 2.2.8
-    # https://github.com/streetpea/chiaki4deck/pull/355
-    (fetchpatch2 {
-      url = "https://github.com/streetpea/chiaki4deck/commit/e5806ae39cc6e8632d0f8cccefb5b7ddd458951a.patch?full_index=1";
-      hash = "sha256-0oGhymCZkhckJkvP64WNc4aaEzXlXYI84S7Blq7WgVw=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
