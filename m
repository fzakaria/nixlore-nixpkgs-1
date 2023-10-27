From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/48] polkit: use env
Date: Fri, 27 Oct 2023 11:34:31 +0000
Message-ID: <263773.patch.1c3bd66289e3@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/1c3bd66289e3639b3e1c1c2d894a53c4e9915c14
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/polkit/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
index c23bfe2ebeb8..d844bc82d163 100644
--- a/pkgs/development/libraries/polkit/default.nix
+++ b/pkgs/development/libraries/polkit/default.nix
@@ -131,7 +131,7 @@ stdenv.mkDerivation rec {
   # at install time but Meson does not support this
   # so we need to convince it to install all files to a temporary
   # location using DESTDIR and then move it to proper one in postInstall.
-  DESTDIR = "${placeholder "out"}/dest";
+  env.DESTDIR = "${placeholder "out"}/dest";
 
   inherit doCheck;
 
@@ -166,17 +166,17 @@ stdenv.mkDerivation rec {
   postInstall = ''
     # Move stuff from DESTDIR to proper location.
     # We use rsync to merge the directories.
-    rsync --archive "${DESTDIR}/etc" "$out"
-    rm --recursive "${DESTDIR}/etc"
-    rsync --archive "${DESTDIR}${system}"/* "$out"
-    rm --recursive "${DESTDIR}${system}"/*
-    rmdir --parents --ignore-fail-on-non-empty "${DESTDIR}${system}"
+    rsync --archive "''${DESTDIR}/etc" "$out"
+    rm --recursive "''${DESTDIR}/etc"
+    rsync --archive "''${DESTDIR}${system}"/* "$out"
+    rm --recursive "''${DESTDIR}${system}"/*
+    rmdir --parents --ignore-fail-on-non-empty "''${DESTDIR}${system}"
     for o in $(getAllOutputNames); do
-        rsync --archive "${DESTDIR}/''${!o}" "$(dirname "''${!o}")"
-        rm --recursive "${DESTDIR}/''${!o}"
+        rsync --archive "''${DESTDIR}/''${!o}" "$(dirname "''${!o}")"
+        rm --recursive "''${DESTDIR}/''${!o}"
     done
     # Ensure the DESTDIR is removed.
-    destdirContainer="$(dirname "${DESTDIR}")"
+    destdirContainer="$(dirname "''${DESTDIR}")"
     pushd "$destdirContainer"; rmdir --parents "''${DESTDIR##$destdirContainer/}${builtins.storeDir}"; popd
   '';
 
