From: "znaniye" <zn4niye@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: add preBuild
Date: Sat, 02 Dec 2023 15:36:24 +0000
Message-ID: <271701.patch.dd7ba8ff6036@nixpkgs.nixlore.dev>
In-Reply-To: <271701@nixpkgs.nixlore.dev>
References: <271701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271701/commits/dd7ba8ff6036fe2f12ef5ea86c7e4eecd81ce25c
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/odin/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
index 152ee99fcb1c..25227627a394 100644
--- a/pkgs/development/compilers/odin/default.nix
+++ b/pkgs/development/compilers/odin/default.nix
@@ -46,6 +46,12 @@ in stdenv.mkDerivation rec {
     "release"
   ];
 
+  preBuild = ''
+        cd vendor/stb/src
+        make
+        cd ../../..
+  '';
+
   installPhase = ''
     runHook preInstall
 
