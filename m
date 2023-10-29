From: "olus2000" <alsabak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] factor-lang: fix upgrade to include changes from 8d999d4
Date: Sun, 29 Oct 2023 20:29:10 +0000
Message-ID: <264231.patch.85d04f272abf@nixpkgs.nixlore.dev>
In-Reply-To: <264231@nixpkgs.nixlore.dev>
References: <264231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264231/commits/85d04f272abfca4a2dc5bd91ca128bf1fe1a49e8
X-GitHub-Login: olus2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/factor-lang/factor99.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/factor-lang/factor99.nix b/pkgs/development/compilers/factor-lang/factor99.nix
index 5d60f1d51568..85ff98a28ba1 100644
--- a/pkgs/development/compilers/factor-lang/factor99.nix
+++ b/pkgs/development/compilers/factor-lang/factor99.nix
@@ -150,6 +150,11 @@ stdenv.mkDerivation {
       done)> $out/lib/factor/ld.so.cache
 
     make -j$NIX_BUILD_CORES linux-x86-64
+    printf "First build from upstream boot image\n" >&2
+    ./build.sh bootstrap
+    printf "Rebuild boot image\n" >&2
+    ./factor -script -e='"unix-x86.64" USING: system bootstrap.image memory ; make-image save 0 exit'
+    printf "Second build from local boot image\n" >&2
     ./build.sh bootstrap
     runHook postBuild
   '';
@@ -214,5 +219,6 @@ stdenv.mkDerivation {
     license = licenses.bsd2;
     maintainers = with maintainers; [ vrthra spacefrogg ];
     platforms = lib.intersectLists platforms.x86_64 platforms.linux;
+    mainProgram = "factor";
   };
 }
