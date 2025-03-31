From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chawan: fix build on darwin
Date: Mon, 31 Mar 2025 14:45:25 +0000
Message-ID: <394941.patch.1f18816d1288@nixpkgs.nixlore.dev>
In-Reply-To: <394941@nixpkgs.nixlore.dev>
References: <394941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394941/commits/1f18816d1288d7191ac51454212df4f25ab3cb8e
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chawan/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index d58ac515b596..662a283fe0ac 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -46,12 +46,15 @@ stdenv.mkDerivation {
     pkg-config
   ];
 
-  buildInputs = [
-    curlMinimal
-    libseccomp
-    ncurses
-    zlib
-  ];
+  buildInputs =
+    [
+      curlMinimal
+      ncurses
+      zlib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libseccomp
+    ];
 
   buildFlags = [
     "all"
@@ -83,6 +86,5 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ jtbx ];
     mainProgram = "cha";
-    broken = stdenv.hostPlatform.isDarwin; # pending PR #292043
   };
 }
