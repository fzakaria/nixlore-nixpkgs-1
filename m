From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hpcg: cleanup, add runHooks to InstallPhase
Date: Thu, 26 Sep 2024 19:29:58 +0000
Message-ID: <344718.patch.7301f5b7d27c@nixpkgs.nixlore.dev>
In-Reply-To: <344718@nixpkgs.nixlore.dev>
References: <344718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344718/commits/7301f5b7d27c1ded589dfd743e071f42e1b89cfe
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hpcg/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/hpcg/default.nix b/pkgs/tools/misc/hpcg/default.nix
index 3ae5e7e1404a..705b095b1d80 100644
--- a/pkgs/tools/misc/hpcg/default.nix
+++ b/pkgs/tools/misc/hpcg/default.nix
@@ -9,19 +9,23 @@ stdenv.mkDerivation rec {
     sha256 = "197lw2nwmzsmfsbvgvi8z7kj69n374kgfzzp8pkmk7mp2vkk991k";
   };
 
-  dontConfigure = true;
-
-  enableParallelBuilding = true;
-
   buildInputs = [ mpi ];
 
   makeFlags = [ "arch=Linux_MPI" ];
 
+  enableParallelBuilding = true;
+
+  dontConfigure = true;
+
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share/hpcg
 
     cp bin/xhpcg $out/bin
     cp bin/hpcg.dat $out/share/hpcg
+
+    runHook postInstall
   '';
 
   meta = with lib; {
