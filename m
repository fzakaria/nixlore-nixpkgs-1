From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endless-sky: fix cross build
Date: Mon, 13 Jan 2025 14:32:42 +0000
Message-ID: <373468.patch.c6f41fa69a1b@nixpkgs.nixlore.dev>
In-Reply-To: <373468@nixpkgs.nixlore.dev>
References: <373468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373468/commits/c6f41fa69a1b3de5dbe389d02450d334c43c5966
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endless-sky/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
index a27bc6e31024..1fe5d05eff48 100644
--- a/pkgs/by-name/en/endless-sky/package.nix
+++ b/pkgs/by-name/en/endless-sky/package.nix
@@ -41,13 +41,16 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  nativeBuildInputs = [
+    scons
+  ];
+
   buildInputs = [
     SDL2
     libpng
     libjpeg
     glew
     openal
-    scons
     libmad
     libuuid
   ];
