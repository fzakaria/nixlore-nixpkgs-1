From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stardust: unbreak
Date: Sat, 08 Mar 2025 16:52:42 +0000
Message-ID: <388247.patch.084f70e997d8@nixpkgs.nixlore.dev>
In-Reply-To: <388247@nixpkgs.nixlore.dev>
References: <388247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388247/commits/084f70e997d8c1357134d99b0b02655709ba2bb2
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust/package.nix       |  2 ++
 pkgs/by-name/st/stardust/pointer-fix.patch | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/st/stardust/pointer-fix.patch

diff --git a/pkgs/by-name/st/stardust/package.nix b/pkgs/by-name/st/stardust/package.nix
index 53d67ab628d0..081e5686aa98 100644
--- a/pkgs/by-name/st/stardust/package.nix
+++ b/pkgs/by-name/st/stardust/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
     libGL
   ];
 
+  patches = [ ./pointer-fix.patch ];
+
   installFlags = [ "bindir=\${out}/bin" ];
 
   hardeningDisable = [ "format" ];
diff --git a/pkgs/by-name/st/stardust/pointer-fix.patch b/pkgs/by-name/st/stardust/pointer-fix.patch
new file mode 100644
index 000000000000..0dece3c2039e
--- /dev/null
+++ b/pkgs/by-name/st/stardust/pointer-fix.patch
@@ -0,0 +1,13 @@
+diff --git a/src/obj.c b/src/obj.c
+index 66d528b..ab08a4f 100644
+--- a/src/obj.c
++++ b/src/obj.c
+@@ -183,7 +183,7 @@ static short intnpar(char *line, int mode, struct face *face) {
+  */
+ #define ALLOC_MORE 100
+ GLuint obj_load(Obj *object, const char *obj_file) {
+-  gzFile *gzp = NULL;
++  gzFile gzp = NULL;
+   char line[1024], command[1024];
+ 
+   char filename_mtl[256] = "\0";
