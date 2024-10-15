From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystfel: 0.11.0 -> 0.11.1
Date: Tue, 15 Oct 2024 11:11:44 +0000
Message-ID: <348763.patch.1747c62f4b3d@nixpkgs.nixlore.dev>
In-Reply-To: <348763@nixpkgs.nixlore.dev>
References: <348763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348763/commits/1747c62f4b3d164e8c2915a803ae39a91aea453f
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/physics/crystfel/default.nix      |  7 ++---
 .../physics/crystfel/gui-path-issue.patch     | 27 -------------------
 2 files changed, 2 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/applications/science/physics/crystfel/gui-path-issue.patch

diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
index b6f8a0d6f13c..a8f2b65b669f 100644
--- a/pkgs/applications/science/physics/crystfel/default.nix
+++ b/pkgs/applications/science/physics/crystfel/default.nix
@@ -187,10 +187,10 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "crystfel";
-  version = "0.11.0";
+  version = "0.11.1";
   src = fetchurl {
     url = "https://www.desy.de/~twhite/crystfel/crystfel-${version}.tar.gz";
-    sha256 = "sha256-ogNHWYfbxRmB5TdK8K0JpcCnYOOyXapQGSPh8mfp+Tc=";
+    sha256 = "sha256-vZuN9dYnowySC/OX0EZB0mbhoBOyRiOWfX9d6sl1lKQ=";
   };
   nativeBuildInputs = [ meson pkg-config ninja flex bison doxygen opencl-headers makeWrapper ]
     ++ lib.optionals withGui [ wrapGAppsHook3 ];
@@ -220,9 +220,6 @@ stdenv.mkDerivation rec {
     # on darwin at least, we need to link to a separate argp library;
     # this patch adds a test for this and the necessary linker options
     ./link-to-argp-standalone-if-needed.patch
-    # hotfix for an issue that occurs (at least) on NixOS:
-    # if the temporary path is too long, we get a segfault
-    ./gui-path-issue.patch
   ];
 
   # CrystFEL calls mosflm by searching PATH for it. We could've create a wrapper script that sets the PATH, but
diff --git a/pkgs/applications/science/physics/crystfel/gui-path-issue.patch b/pkgs/applications/science/physics/crystfel/gui-path-issue.patch
deleted file mode 100644
index 28cd0280e8f6..000000000000
--- a/pkgs/applications/science/physics/crystfel/gui-path-issue.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/src/gui_index.c b/src/gui_index.c
-index 2cc8e8db..13be77d5 100644
---- a/src/gui_index.c
-+++ b/src/gui_index.c
-@@ -540,6 +540,7 @@ static void delete_gui_tempdir(char *tmpdir)
- {
- 	char *path;
- 	int i;
-+	size_t pathlen;
- 
- 	/* List of files which it's safe to delete */
- 	char *files[] = {"gmon.out", "mosflm.lp", "SUMMARY", "XDS.INP",
-@@ -552,11 +553,12 @@ static void delete_gui_tempdir(char *tmpdir)
- 
- 	if ( tmpdir == NULL ) return;
- 
--	path = calloc(strlen(tmpdir)+64, 1);
-+	pathlen = strlen(tmpdir)+64;
-+	path = calloc(pathlen, 1);
- 	if ( path == NULL ) return;
- 
- 	for ( i=0; i<n_files; i++ ) {
--		snprintf(path, 127, "%s/%s", tmpdir, files[i]);
-+		snprintf(path, pathlen, "%s/%s", tmpdir, files[i]);
- 		unlink(path);
- 	}
- 
