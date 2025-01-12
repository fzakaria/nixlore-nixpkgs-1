From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamripper: fix compilation
Date: Sun, 12 Jan 2025 10:31:19 +0000
Message-ID: <373144.patch.2c3a317e91f5@nixpkgs.nixlore.dev>
In-Reply-To: <373144@nixpkgs.nixlore.dev>
References: <373144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373144/commits/2c3a317e91f52669e3728153355463469cc94a9e
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/streamripper/fix-compilation.patch | 12 ++++++++++++
 pkgs/by-name/st/streamripper/package.nix           |  4 ++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/st/streamripper/fix-compilation.patch

diff --git a/pkgs/by-name/st/streamripper/fix-compilation.patch b/pkgs/by-name/st/streamripper/fix-compilation.patch
new file mode 100644
index 000000000000..2aa7f8d72e1d
--- /dev/null
+++ b/pkgs/by-name/st/streamripper/fix-compilation.patch
@@ -0,0 +1,12 @@
+diff --git a/lib/argv.c b/lib/argv.c
+index 42b260b..efcd8c6 100644
+--- a/lib/argv.c
++++ b/lib/argv.c
+@@ -70,6 +70,7 @@ extern char *malloc ();		/* Standard memory allocater */
+ extern char *realloc ();	/* Standard memory reallocator */
+ extern void free ();		/* Free malloc'd memory */
+ extern char *strdup ();		/* Duplicate a string */
++extern char *strcpy ();		/* Copy a string */
+ #endif
+ 
+ #endif	/* ANSI_PROTOTYPES */
diff --git a/pkgs/by-name/st/streamripper/package.nix b/pkgs/by-name/st/streamripper/package.nix
index 50ec647755ab..7e93a956ca9d 100644
--- a/pkgs/by-name/st/streamripper/package.nix
+++ b/pkgs/by-name/st/streamripper/package.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "0hnyv3206r0rfprn3k7k6a0j959kagsfyrmyjm3gsf3vkhp5zmy1";
   };
 
+  patches = [
+    ./fix-compilation.patch
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     glib
