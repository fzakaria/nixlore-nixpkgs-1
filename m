From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libmp3splt: drop
Date: Sun, 18 May 2025 03:14:20 +0000
Message-ID: <408228.patch.42821637e280@nixpkgs.nixlore.dev>
In-Reply-To: <408228@nixpkgs.nixlore.dev>
References: <408228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408228/commits/42821637e280a192427630e7f94e15b0e42c06d1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libmp3splt/fix-buffer-overflow.patch   | 106 ------------------
 pkgs/by-name/li/libmp3splt/package.nix        |  43 -------
 2 files changed, 149 deletions(-)
 delete mode 100644 pkgs/by-name/li/libmp3splt/fix-buffer-overflow.patch
 delete mode 100644 pkgs/by-name/li/libmp3splt/package.nix

diff --git a/pkgs/by-name/li/libmp3splt/fix-buffer-overflow.patch b/pkgs/by-name/li/libmp3splt/fix-buffer-overflow.patch
deleted file mode 100644
index 69275215a807..000000000000
--- a/pkgs/by-name/li/libmp3splt/fix-buffer-overflow.patch
+++ /dev/null
@@ -1,106 +0,0 @@
-From 2c0bb6891349ed880634352e4551ed48002e53eb Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?S=C3=A9rgio=20M=2E=20Basto?= <sergio@serjux.com>
-Date: Fri, 4 Aug 2023 13:54:03 +0100
-Subject: [PATCH] fix snprintf overflow
-
-fix *** buffer overflow detected ***: terminated
-
-fix #367
----
- src/oformat_parser.c | 20 ++++++++++----------
- 1 file changed, 10 insertions(+), 10 deletions(-)
-
-diff --git a/src/oformat_parser.c b/src/oformat_parser.c
-index 7bc5edcf..3775d035 100644
---- a/src/oformat_parser.c
-+++ b/src/oformat_parser.c
-@@ -534,7 +534,7 @@ int splt_of_put_output_format_filename(splt_state *state, int current_split)
-               int max_number_of_digits = splt_u_get_requested_num_of_digits(state,
-                   state->oformat.format[i], &requested_num_of_digits, SPLT_FALSE);
- 
--              snprintf(temp + offset, temp_len, "%s", format);
-+              snprintf(temp + offset, temp_len - offset, "%s", format);
- 
-               fm_length = strlen(temp) + 1 + max_number_of_digits;
-               if ((fm = malloc(fm_length * sizeof(char))) == NULL)
-@@ -564,7 +564,7 @@ int splt_of_put_output_format_filename(splt_state *state, int current_split)
-           //
-           if (artist_or_performer != NULL)
-           {
--            snprintf(temp+2,temp_len, "%s", state->oformat.format[i]+2);
-+            snprintf(temp+2,temp_len-2, "%s", state->oformat.format[i]+2);
- 
-             int artist_length = 0;
-             artist_length = strlen(artist_or_performer);
-@@ -609,7 +609,7 @@ int splt_of_put_output_format_filename(splt_state *state, int current_split)
-           //
-           if (artist != NULL)
-           {
--            snprintf(temp+2,temp_len, "%s", state->oformat.format[i]+2);
-+            snprintf(temp+2,temp_len-2, "%s", state->oformat.format[i]+2);
- 
-             int artist_length = 0;
-             artist_length = strlen(artist);
-@@ -655,7 +655,7 @@ int splt_of_put_output_format_filename(splt_state *state, int current_split)
-           {
-             int album_length = 0;
-             album_length = strlen(album);
--            snprintf(temp+2, temp_len, "%s", state->oformat.format[i]+2);
-+            snprintf(temp+2, temp_len-2, "%s", state->oformat.format[i]+2);
- 
-             fm_length = strlen(temp) + album_length + 1;
-           }
-@@ -699,7 +699,7 @@ int splt_of_put_output_format_filename(splt_state *state, int current_split)
-           {
-             int genre_length = 0;
-             genre_length = strlen(genre);
--            snprintf(temp+2, temp_len, "%s", state->oformat.format[i]+2);
-+            snprintf(temp+2, temp_len-2, "%s", state->oformat.format[i]+2);
- 
-             fm_length = strlen(temp) + genre_length + 1;
-           }
-@@ -743,7 +743,7 @@ int splt_of_put_output_format_filename(splt_state *state, int current_split)
-           {
-             int title_length = 0;
-             title_length = strlen(title);
--            snprintf(temp+2, temp_len, "%s", state->oformat.format[i]+2);
-+            snprintf(temp+2, temp_len-2, "%s", state->oformat.format[i]+2);
- 
-             fm_length = strlen(temp) + title_length + 1;
-           }
-@@ -787,7 +787,7 @@ int splt_of_put_output_format_filename(splt_state *state, int current_split)
-           {
-             int performer_length = 0;
-             performer_length = strlen(performer);
--            snprintf(temp+2, temp_len, "%s", state->oformat.format[i]+2);
-+            snprintf(temp+2, temp_len-2, "%s", state->oformat.format[i]+2);
- 
-             fm_length = strlen(temp) + performer_length + 1;
-           }
-@@ -862,7 +862,7 @@ int splt_of_put_output_format_filename(splt_state *state, int current_split)
-             const char *format =
-               splt_u_get_format_ptr(state->oformat.format[i], temp, NULL);
- 
--            snprintf(temp + 4, temp_len, "%s", format + 2);
-+            snprintf(temp + 4, temp_len-4, "%s", format + 2);
-             fm_length = strlen(temp) + 1 + max_num_of_digits;
-           }
-           else
-@@ -903,7 +903,7 @@ int splt_of_put_output_format_filename(splt_state *state, int current_split)
-             original_filename = strdup(splt_su_get_fname_without_path(splt_t_get_filename_to_split(state)));
-             if (original_filename)
-             {
--              snprintf(temp+2,temp_len, "%s", state->oformat.format[i]+2);
-+              snprintf(temp+2,temp_len-2 , "%s", state->oformat.format[i]+2);
- 
-               splt_su_cut_extension(original_filename);
- 
-@@ -934,7 +934,7 @@ int splt_of_put_output_format_filename(splt_state *state, int current_split)
- 
-             if (last_dir)
-             {
--              snprintf(temp+2, temp_len, "%s", state->oformat.format[i]+2);
-+              snprintf(temp+2, temp_len-2, "%s", state->oformat.format[i]+2);
- 
-               int last_dir_length = strlen(last_dir);
- 
\ No newline at end of file
diff --git a/pkgs/by-name/li/libmp3splt/package.nix b/pkgs/by-name/li/libmp3splt/package.nix
deleted file mode 100644
index 95a2e33bdb46..000000000000
--- a/pkgs/by-name/li/libmp3splt/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libtool,
-  libmad,
-  libid3tag,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libmp3splt";
-  version = "0.9.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/mp3splt/${pname}-${version}.tar.gz";
-    sha256 = "1p1mn2hsmj5cp40fnc8g1yfvk72p8pjxi866gjdkgjsqrr7xdvih";
-  };
-
-  patches = [
-    # Fix buffer overflow in string formatting: https://github.com/mp3splt/mp3splt/pull/368
-    ./fix-buffer-overflow.patch
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-  nativeBuildInputs = [ libtool ];
-  buildInputs = [
-    libmad
-    libid3tag
-  ];
-
-  configureFlags = [ "--disable-pcre" ];
-
-  meta = with lib; {
-    homepage = "https://sourceforge.net/projects/mp3splt/";
-    description = "Utility to split mp3, ogg vorbis and FLAC files without decoding";
-    maintainers = with maintainers; [ bosu ];
-    platforms = platforms.unix;
-    license = licenses.gpl2;
-  };
-}
