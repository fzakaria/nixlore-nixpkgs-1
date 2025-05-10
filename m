From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptask: drop
Date: Sat, 10 May 2025 15:37:58 +0000
Message-ID: <405923.patch.80bfdb151694@nixpkgs.nixlore.dev>
In-Reply-To: <405923@nixpkgs.nixlore.dev>
References: <405923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405923/commits/80bfdb151694fd4f0852e588902393ae422c0941
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is dead, but still builds because the source tarball is cached. The release is from 2017
---
 pkgs/by-name/pt/ptask/json_c_is_error.patch | 13 ------
 pkgs/by-name/pt/ptask/package.nix           | 50 ---------------------
 pkgs/by-name/pt/ptask/tw-version.patch      | 11 -----
 pkgs/top-level/aliases.nix                  |  1 +
 4 files changed, 1 insertion(+), 74 deletions(-)
 delete mode 100644 pkgs/by-name/pt/ptask/json_c_is_error.patch
 delete mode 100644 pkgs/by-name/pt/ptask/package.nix
 delete mode 100644 pkgs/by-name/pt/ptask/tw-version.patch

diff --git a/pkgs/by-name/pt/ptask/json_c_is_error.patch b/pkgs/by-name/pt/ptask/json_c_is_error.patch
deleted file mode 100644
index 435c8b26e6f7..000000000000
--- a/pkgs/by-name/pt/ptask/json_c_is_error.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/tw.c b/src/tw.c
-index 602f7b3..ca601cd 100644
---- a/src/tw.c
-+++ b/src/tw.c
-@@ -163,7 +163,7 @@ static struct json_object *task_exec_json(const char *opts)
- 
- 	free(cmd);
- 
--	if (o && is_error(o))
-+	if (!o)
- 		return NULL;
- 
- 	return o;
diff --git a/pkgs/by-name/pt/ptask/package.nix b/pkgs/by-name/pt/ptask/package.nix
deleted file mode 100644
index 88fff269fc71..000000000000
--- a/pkgs/by-name/pt/ptask/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  makeWrapper,
-  gtk3,
-  json_c,
-  taskwarrior2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ptask";
-  version = "1.0.0";
-
-  src = fetchurl {
-    url = "https://wpitchoune.net/ptask/files/ptask-${version}.tar.gz";
-    sha256 = "13nirr7b29bv3w2zc8zxphhmc9ayhs61i11jl4819nabk7vy1kdq";
-  };
-
-  buildInputs = [
-    gtk3
-    json_c
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
-
-  patches = [
-    ./tw-version.patch
-    ./json_c_is_error.patch
-  ];
-
-  preFixup = ''
-    wrapProgram "$out/bin/ptask" \
-      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
-      --prefix PATH : "${taskwarrior2}/bin"
-  '';
-
-  meta = with lib; {
-    homepage = "http://wpitchoune.net/ptask/";
-    description = "GTK-based GUI for taskwarrior";
-    mainProgram = "ptask";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.spacefrogg ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/pt/ptask/tw-version.patch b/pkgs/by-name/pt/ptask/tw-version.patch
deleted file mode 100644
index 995fffeda2f8..000000000000
--- a/pkgs/by-name/pt/ptask/tw-version.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/tw.c	2017-02-21 22:56:19.289037608 +0100
-+++ b/src/tw.c	2017-02-21 22:57:04.726814256 +0100
-@@ -116,7 +116,7 @@
- 	    || !strcmp(ver, "2.3.0")
- 	    || !strcmp(ver, "2.4.0")
- 	    || !strcmp(ver, "2.4.1")
--	    || !strcmp(ver, "2.5.0"))
-+	    || !strcmp(ver, "2.5.1"))
- 		return 1;
- 	else
- 		return 0;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 08350e4c731c..d2b3b641ad1b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1546,6 +1546,7 @@ mapAliases {
   proxmark3-rrg = proxmark3; # Added 2023-07-25
   psensor = throw "'psensor' has been removed due to lack of maintenance upstream. Consider using 'mission-center', 'resources' or 'monitorets' instead"; # Added 2024-09-14
   psstop = throw "'psstop' has been removed because the upstream repo has been archived"; # Added 2025-05-10
+  ptask = throw "'ptask' has been removed because its upstream is unavailable"; # Added 2025-05-10
   pwndbg = throw "'pwndbg' has been removed due to dependency version incompatibilities that are infeasible to maintain in nixpkgs. Use the downstream flake that pwndbg provides instead: https://github.com/pwndbg/pwndbg"; # Added 2025-02-09
   pxlib = throw "pxlib has been removed due to failing to build and lack of upstream maintenance"; # Added 2025-04-28
   pxview = throw "pxview has been removed due to failing to build and lack of upstream maintenance"; # Added 2025-04-28
