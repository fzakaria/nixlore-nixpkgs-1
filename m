From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maelstrom: remove register keyword; fix clang
Date: Mon, 28 Oct 2024 08:23:07 +0000
Message-ID: <351835.patch.f1644ee95e79@nixpkgs.nixlore.dev>
In-Reply-To: <351835@nixpkgs.nixlore.dev>
References: <351835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351835/commits/f1644ee95e799784e221e4b37036af628af4c6a7
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c++17 doesn't support register keyword. patch out the few uses of it.
---
 pkgs/games/maelstrom/c++17-fixes.diff | 32 +++++++++++++++++++++++++++
 pkgs/games/maelstrom/default.nix      |  8 +++++--
 2 files changed, 38 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/games/maelstrom/c++17-fixes.diff

diff --git a/pkgs/games/maelstrom/c++17-fixes.diff b/pkgs/games/maelstrom/c++17-fixes.diff
new file mode 100644
index 000000000000..fa43edfb6747
--- /dev/null
+++ b/pkgs/games/maelstrom/c++17-fixes.diff
@@ -0,0 +1,32 @@
+diff --git a/fastrand.cpp b/fastrand.cpp
+index 3714f02..d1cf224 100644
+--- a/fastrand.cpp
++++ b/fastrand.cpp
+@@ -30,10 +30,10 @@ Uint32 GetRandSeed(void)
+ Uint16 FastRandom(Uint16 range)
+ {
+ 	Uint16 result;
+-	register Uint32 calc;
+-	register Uint32 regD0;
+-	register Uint32 regD1;
+-	register Uint32 regD2;
++	Uint32 calc;
++	Uint32 regD0;
++	Uint32 regD1;
++	Uint32 regD2;
+ 
+ #ifdef SERIOUS_DEBUG
+   fprintf(stderr, "FastRandom(%hd)  Seed in: %lu ", range, randomSeed);
+diff --git a/screenlib/SDL_FrameBuf.cpp b/screenlib/SDL_FrameBuf.cpp
+index 2f7b44c..c8e394b 100644
+--- a/screenlib/SDL_FrameBuf.cpp
++++ b/screenlib/SDL_FrameBuf.cpp
+@@ -555,7 +555,7 @@ static inline void memswap(Uint8 *dst, Uint8 *src, Uint8 len)
+ 	}
+ #else
+ 	/* Swap two buffers using a temporary variable */
+-	register Uint8 tmp;
++	Uint8 tmp;
+ 
+ 	while ( len-- ) {
+ 		tmp = *dst;
diff --git a/pkgs/games/maelstrom/default.nix b/pkgs/games/maelstrom/default.nix
index 45318987dca6..675a85dd8681 100644
--- a/pkgs/games/maelstrom/default.nix
+++ b/pkgs/games/maelstrom/default.nix
@@ -9,8 +9,12 @@ stdenv.mkDerivation rec {
     sha256 = "0dm0m5wd7amrsa8wnrblkv34sq4v4lglc2wfx8klfkdhyhi06s4k";
   };
 
-  # this fixes a typedef compilation error with gcc-3.x
-  patches = [ ./fix-compilation.patch ];
+  patches = [
+    # this fixes a typedef compilation error with gcc-3.x
+    ./fix-compilation.patch
+    # removes register keyword
+    ./c++17-fixes.diff
+  ];
 
   buildInputs = [ SDL2 SDL2_net ];
 
