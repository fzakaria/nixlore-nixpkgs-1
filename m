From: "360ied" <19516527+360ied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] checkpoint
Date: Tue, 01 Oct 2024 18:46:49 +0000
Message-ID: <345753.patch.01b8d06f8e1c@nixpkgs.nixlore.dev>
In-Reply-To: <345753@nixpkgs.nixlore.dev>
References: <345753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345753/commits/01b8d06f8e1c7ee689b04c36086e5cb799b200cb
X-GitHub-Login: 360ied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/classicube/default.nix       |  6 +++---
 pkgs/games/classicube/fix-linking.patch | 13 +++++++------
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
index d0c7fd79475a..cee0656943a5 100644
--- a/pkgs/games/classicube/default.nix
+++ b/pkgs/games/classicube/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ClassiCube";
-  version = "1.3.6";
+  version = "1.3.7";
 
   src = fetchFromGitHub {
     owner = "UnknownShadow200";
     repo = "ClassiCube";
     rev = version;
-    sha256 = "sha256-7VPn5YXNoAR3ftYMDQuQRqeMCrbyB56ir1sQWBiPWAI=";
+    sha256 = "sha256-ZITyfxkQB4Jpm2ZsQyM+ouPLqCVmGB7UZRXDSU/BX0k=";
   };
 
   nativeBuildInputs = [ dos2unix makeWrapper copyDesktopItems ];
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     ./font-location.patch
     # For some reason, the Makefile doesn't link
     # with libcurl and openal when ClassiCube requires them.
-    ./fix-linking.patch
+    # ./fix-linking.patch
   ];
 
   font_path = "${liberation_ttf}/share/fonts/truetype";
diff --git a/pkgs/games/classicube/fix-linking.patch b/pkgs/games/classicube/fix-linking.patch
index 4fc0e826cb4a..a35d19caaca4 100644
--- a/pkgs/games/classicube/fix-linking.patch
+++ b/pkgs/games/classicube/fix-linking.patch
@@ -1,13 +1,14 @@
 diff --git a/Makefile b/Makefile
-index 83188ce..3439cdb 100644
+index a10eb5214..70e2f720e 100644
 --- a/Makefile
 +++ b/Makefile
-@@ -40,7 +40,7 @@ LIBS=-mwindows -lws2_32 -lwininet -lwinmm -limagehlp -lcrypt32 -ld3d9
- endif
+@@ -55,7 +55,7 @@ endif
  
  ifeq ($(PLAT),linux)
--LIBS=-lX11 -lXi -lpthread -lGL -lm -ldl
-+LIBS=-lX11 -lXi -lpthread -lGL -lm -ldl -lcurl -lopenal
+ 	CFLAGS  += -DCC_BUILD_ICON
+-	LIBS    =  -lX11 -lXi -lpthread -lGL -ldl
++	LIBS    =  -lX11 -lXi -lpthread -lGL -ldl -lcurl -lopenal
+ 	BUILD_DIR = build-linux
  endif
  
- ifeq ($(PLAT),sunos)
+
