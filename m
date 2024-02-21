From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] kicad.passthru.updateScript: use nix-prefetch
Date: Wed, 21 Feb 2024 02:12:44 +0000
Message-ID: <290338.patch.4b98526f7538@nixpkgs.nixlore.dev>
In-Reply-To: <290338@nixpkgs.nixlore.dev>
References: <290338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290338/commits/4b98526f7538a361595d2e5c1b90fc0f46be472a
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this reuses the fetcher implementation in nixpkgs
  which allows for prefetching special case fetchers
    such as fetchFromGitLab with repack = true;
and switches the hash to SRI

regenerated the versions.nix file with latest revs and "hash"

and some minor script cleanup
---
 .../science/electronics/kicad/default.nix     |  6 +-
 .../science/electronics/kicad/update.sh       | 55 ++++++++-----------
 .../science/electronics/kicad/versions.nix    | 48 ++++++++--------
 3 files changed, 50 insertions(+), 59 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index f22199cbb3a7..c1a38b30081d 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -71,7 +71,7 @@
 #         owner = "code";
 #         repo = "kicad";
 #         rev = "fd22fe8e374ce71d57e9f683ba996651aa69fa4e";
-#         sha256 = "sha256-F8qugru/jU3DgZSpQXQhRGNFSk0ybFRkpyWb7HAGBdc=";
+#         hash = "sha256-F8qugru/jU3DgZSpQXQhRGNFSk0ybFRkpyWb7HAGBdc=";
 #       };
 #     };
 #   });
@@ -90,7 +90,7 @@ let
     owner = "code";
     repo = "kicad";
     rev = versionsImport.${baseName}.kicadVersion.src.rev;
-    sha256 = versionsImport.${baseName}.kicadVersion.src.sha256;
+    hash = versionsImport.${baseName}.kicadVersion.src.hash;
   };
 
   libSrcFetch = name: fetchFromGitLab {
@@ -98,7 +98,7 @@ let
     owner = "libraries";
     repo = "kicad-${name}";
     rev = versionsImport.${baseName}.libVersion.libSources.${name}.rev;
-    sha256 = versionsImport.${baseName}.libVersion.libSources.${name}.sha256;
+    hash = versionsImport.${baseName}.libVersion.libSources.${name}.hash;
     name = if (name == "packages3d") then "source.tar.gz" else "source";
     repack = (name == "packages3d");
   };
diff --git a/pkgs/applications/science/electronics/kicad/update.sh b/pkgs/applications/science/electronics/kicad/update.sh
index b47e2d84b336..48a67f84a22c 100755
--- a/pkgs/applications/science/electronics/kicad/update.sh
+++ b/pkgs/applications/science/electronics/kicad/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils git nix curl jq
+#!nix-shell -i bash -p coreutils git nix-prefetch curl jq
 # shellcheck shell=bash enable=all
 
 set -e
@@ -9,13 +9,6 @@ shopt -s inherit_errexit
 # this should contain the versions' revs and hashes
 # the stable revs are stored only for ease of skipping
 
-# by default nix-prefetch-url uses XDG_RUNTIME_DIR as tmp
-# which is /run/user/1000, which defaults to 10% of your RAM
-# unless you have over 64GB of ram that'll be insufficient
-# resulting in "tar: no space left on device" for packages3d
-# hence:
-export TMPDIR=/tmp
-
 # if something goes unrepairably wrong, run 'update.sh all clean'
 
 # TODO
@@ -25,7 +18,7 @@ export TMPDIR=/tmp
 # if there is, default to commiting?
 #   won't work when running in parallel?
 # remove items left in /nix/store?
-# reuse hashes of already checked revs (to avoid redownloading testing's packages3d)
+# reuse hashes of revs already checked elsewhere (to avoid redownloading testing's packages3d)
 
 # nixpkgs' update.nix passes in UPDATE_NIX_PNAME to indicate which package is being updated
 # assigning a default value to that as shellcheck doesn't like the use of unassigned variables
@@ -54,7 +47,10 @@ testing_branch="$(cut -d '/' -f 3 <<< "${scratch}")"
 # "testing" uses "testing_branch" found above
 all_versions=( "${latest_tag}" testing master )
 
-prefetch="nix-prefetch-url --unpack --quiet"
+prefetch() {
+  # make sure we're using the updated nixpkgs' fetcher implementation
+  nix-prefetch -s -I nixpkgs="${here}/../../../../../." "$@"
+};
 
 clean=""
 check_stable=""
@@ -70,7 +66,8 @@ for arg in "$@" "${UPDATE_NIX_PNAME}"; do
     *unstable|*unstable-small|master|main) check_unstable=1; check_testing="" ;;
     latest|now|today) check_unstable=1; check_testing=1 ;;
     all|both|full) check_stable=1; check_testing=1; check_unstable=1 ;;
-    clean|fix|*fuck) check_stable=1; check_testing=1; check_unstable=1; clean=1 ;;
+    clean|fix) clean=1 ;;
+    *fuck) check_stable=1; check_testing=1; check_unstable=1; clean=1 ;;
     commit) commit=1 ;;
     *) ;;
   esac
@@ -89,16 +86,6 @@ tmp="${here}/,versions.nix.${RANDOM}"
 
 libs=( symbols templates footprints packages3d )
 
-get_rev() {
-    git ls-remote "$@"
-}
-
-gitlab="https://gitlab.com/kicad"
-# append commit hash or tag
-src_pre="https://gitlab.com/api/v4/projects/kicad%2Fcode%2Fkicad/repository/archive.tar.gz?sha="
-lib_pre="https://gitlab.com/api/v4/projects/kicad%2Flibraries%2Fkicad-"
-lib_mid="/repository/archive.tar.gz?sha="
-
 # number of items updated
 count=0
 
@@ -163,20 +150,20 @@ for version in "${all_versions[@]}"; do
         printf "%6ssrc = {\n" ""
 
     echo "Checking src" >&2
-    scratch="$(get_rev "${gitlab}"/code/kicad.git "${src_version}")"
+    scratch="$(git ls-remote https://gitlab.com/kicad/code/kicad.git "${src_version}")"
     src_rev="$(cut -f1 <<< "${scratch}")"
     has_rev="$(grep -sm 1 "\"${pname}\"" -A 4 "${file}" | grep -sm 1 "${src_rev}" || true)"
-    has_hash="$(grep -sm 1 "\"${pname}\"" -A 5 "${file}" | grep -sm 1 "sha256" || true)"
+    has_hash="$(grep -sm 1 "\"${pname}\"" -A 5 "${file}" | grep -sm 1 "hash" || true)"
     old_version="$(grep -sm 1 "\"${pname}\"" -A 3 "${file}" | grep -sm 1 "version" | awk -F "\"" '{print $2}' || true)"
 
     if [[ -n ${has_rev} && -n ${has_hash} && -z ${clean} ]]; then
-      echo "Reusing old ${pname}.src.sha256, already latest .rev at ${old_version}" >&2
+      echo "Reusing old ${pname}.src.hash, already latest .rev at ${old_version}" >&2
       scratch=$(grep -sm 1 "\"${pname}\"" -A 5 "${file}")
       grep -sm 1 "rev" -A 1 <<< "${scratch}"
     else
-          prefetched="$(${prefetch} "${src_pre}${src_rev}")"
+          prefetched="$(prefetch "${pname}.base.src" --rev "${src_rev}")"
           printf "%8srev =\t\t\t\"%s\";\n" "" "${src_rev}"
-          printf "%8ssha256 =\t\t\"%s\";\n" "" "${prefetched}"
+          printf "%8shash =\t\t\t\"%s\";\n" "" "${prefetched}"
           count=$((count+1))
     fi
         printf "%6s};\n" ""
@@ -188,24 +175,28 @@ for version in "${all_versions[@]}"; do
 
           for lib in "${libs[@]}"; do
             echo "Checking ${lib}" >&2
-            url="${gitlab}/libraries/kicad-${lib}.git"
-            scratch="$(get_rev "${url}" "${lib_version}")"
+            url="https://gitlab.com/kicad/libraries/kicad-${lib}.git"
+            scratch="$(git ls-remote "${url}" "${lib_version}")"
             scratch="$(cut -f1 <<< "${scratch}")"
             lib_rev="$(tail -n1 <<< "${scratch}")"
             has_rev="$(grep -sm 1 "\"${pname}\"" -A 19 "${file}" | grep -sm 1 "${lib_rev}" || true)"
-            has_hash="$(grep -sm 1 "\"${pname}\"" -A 20 "${file}" | grep -sm 1 "${lib}.sha256" || true)"
+            has_hash="$(grep -sm 1 "\"${pname}\"" -A 20 "${file}" | grep -sm 1 "${lib}.hash" || true)"
             if [[ -n ${has_rev} && -n ${has_hash} && -z ${clean} ]]; then
-              echo "Reusing old kicad-${lib}-${new_version}.src.sha256, already latest .rev" >&2
+              echo "Reusing old kicad-${lib}-${new_version}.src.hash, already latest .rev" >&2
               scratch="$(grep -sm 1 "\"${pname}\"" -A 20 "${file}")"
               grep -sm 1 "${lib}" -A 1 <<< "${scratch}"
             else
-              prefetched="$(${prefetch} "${lib_pre}${lib}${lib_mid}${lib_rev}")"
+              prefetched="$(prefetch "${pname}.libraries.${lib}.src" --rev "${lib_rev}")"
               printf "%8s%s.rev =\t" "" "${lib}"
               case "${lib}" in
                 symbols|templates) printf "\t" ;; *) ;;
               esac
               printf "\"%s\";\n" "${lib_rev}"
-              printf "%8s%s.sha256 =\t\"%s\";\n" "" "${lib}" "${prefetched}"
+              printf "%8s%s.hash =\t" "" "${lib}"
+              case "${lib}" in
+                symbols) printf "\t" ;; *) ;;
+              esac
+              printf "\"%s\";\n" "${prefetched}"
               count=$((count+1))
             fi
           done
diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
index f6f8db41fd9f..a294bb1c6039 100644
--- a/pkgs/applications/science/electronics/kicad/versions.nix
+++ b/pkgs/applications/science/electronics/kicad/versions.nix
@@ -6,64 +6,64 @@
       version =			"7.0.10";
       src = {
         rev =			"7daac78752749fc919e932be6156914aa83c926f";
-        sha256 =		"0z459yi0s02mwdgbr3xxw43gn9yjhvfkjnsxmns5mksgzsr5nmhh";
+        hash =			"sha256-EFZbsv5Pz1q0rV1bOd2G0if7BuG9j7xe41UADaJPhXw=";
       };
     };
     libVersion = {
       version =			"7.0.10";
       libSources = {
         symbols.rev =		"eedf6c9ddac2816023e817d4dc91032f9d7390b9";
-        symbols.sha256 =	"0nlgmxf9z1vf4g350dfkxql1dawgmw275wqxkgszsfxmhdfpmi9v";
+        symbols.hash =		"sha256-O8V6XYO1O/31mx3zcgSvj6sWKO7TNVDGI26Hn1yvj1o=";
         templates.rev =		"9ce98cc45f3778e05c404edebf0f98de5c247ffe";
-        templates.sha256 =	"0mykfwwik7472i4r0isc5szj3dnmvd0538p0vlmzh4rcgj3pj3vm";
+        templates.hash =	"sha256-dQ95h3wsE/gr3eCiUUDb1bYhvy5MR5BJFIecGTl301c=";
         footprints.rev =	"7061fc9847ecc1b838e60dc6826db534028494f6";
-        footprints.sha256 =	"1az6fzh1lma71mj12bc4bblnmzjayrxhkb8w9rjvlhvvgv33cdmy";
+        footprints.hash =	"sha256-vjY2xn57Q7plThytCXv2Sv5q6VqELRFkDUdVGuB35qs=";
         packages3d.rev =	"d7345b34daaa23acf0d4506ed937fb424b5b18cd";
-        packages3d.sha256 =	"0xzyi4mgyifwc6dppdzh6jq294mkj0a71cwkqw2ymz1kfbksw626";
+        packages3d.hash =	"sha256-0jJyrymCb0KB3Rf6GSHyGcCglp7Wg672CZ0MNQnEr2E=";
       };
     };
   };
   "kicad-testing" = {
     kicadVersion = {
-      version =			"7.0-2024-01-27";
+      version =			"7.0-2024-02-19";
       src = {
-        rev =			"13fcb571f7e5bf4bf142d151651fc577aca32053";
-        sha256 =		"0wvk3wx5lm2jvyip6b96ja464hdzp9klb7b7ng5i3mdldabh0jba";
+        rev =			"f74e4fa73efeac70af9aa4784719cfe7ac37f688";
+        hash =			"sha256-ZNufuzHdJ4NkfkaKB6VRhQ77cG5AGG2RgS/mNUrTpqI=";
       };
     };
     libVersion = {
-      version =			"7.0-2024-01-27";
+      version =			"7.0-2024-02-19";
       libSources = {
         symbols.rev =		"eedf6c9ddac2816023e817d4dc91032f9d7390b9";
-        symbols.sha256 =	"0nlgmxf9z1vf4g350dfkxql1dawgmw275wqxkgszsfxmhdfpmi9v";
+        symbols.hash =		"sha256-O8V6XYO1O/31mx3zcgSvj6sWKO7TNVDGI26Hn1yvj1o=";
         templates.rev =		"9ce98cc45f3778e05c404edebf0f98de5c247ffe";
-        templates.sha256 =	"0mykfwwik7472i4r0isc5szj3dnmvd0538p0vlmzh4rcgj3pj3vm";
+        templates.hash =	"sha256-dQ95h3wsE/gr3eCiUUDb1bYhvy5MR5BJFIecGTl301c=";
         footprints.rev =	"7061fc9847ecc1b838e60dc6826db534028494f6";
-        footprints.sha256 =	"1az6fzh1lma71mj12bc4bblnmzjayrxhkb8w9rjvlhvvgv33cdmy";
+        footprints.hash =	"sha256-vjY2xn57Q7plThytCXv2Sv5q6VqELRFkDUdVGuB35qs=";
         packages3d.rev =	"d7345b34daaa23acf0d4506ed937fb424b5b18cd";
-        packages3d.sha256 =	"0xzyi4mgyifwc6dppdzh6jq294mkj0a71cwkqw2ymz1kfbksw626";
+        packages3d.hash =	"sha256-0jJyrymCb0KB3Rf6GSHyGcCglp7Wg672CZ0MNQnEr2E=";
       };
     };
   };
   "kicad-unstable" = {
     kicadVersion = {
-      version =			"2024-02-07";
+      version =			"2024-02-20";
       src = {
-        rev =			"8efd90e6e89b7fdc6702ad49c2f4fc7cef68a0c9";
-        sha256 =		"0ypsk8r8lk0711qp7wid7y48kb44m0sxzrs991ipxm1j5hmvla6d";
+        rev =			"af02650689f2795aba44f2a396a107854fdecc9b";
+        hash =			"sha256-c1SCYvgErwKulJ33XvAuX0RwZULv9EFQle1MX5GED+Y=";
       };
     };
     libVersion = {
-      version =			"2024-02-07";
+      version =			"2024-02-20";
       libSources = {
-        symbols.rev =		"f33b7bae11538dbcec1b4d5d2c8c2b7816eabab2";
-        symbols.sha256 =	"1vg7cdnnf632gca8dwv8zazqnh04dplvmkf4g1db1dc0bdpnylan";
+        symbols.rev =		"1d1398a66747f3594b8ad1d1872ef5b91d565bee";
+        symbols.hash =		"sha256-KMsJVHs0Laif6LtOM5MIDvMgWYKsY2k8ueMOSBys/xQ=";
         templates.rev =		"ff6e3193e6ff6029f65e7cce8ab39fafeafecdd6";
-        templates.sha256 =	"0mykfwwik7472i4r0isc5szj3dnmvd0538p0vlmzh4rcgj3pj3vm";
-        footprints.rev =	"7ba15cf3f64c245c751adee5751cb6621bfa1900";
-        footprints.sha256 =	"1a2nw989qi5c4zwa5z6dfsxq6nfvrzjdim0lgqhvspqi0kiqbl0a";
-        packages3d.rev =	"7005c85cded7a5d59fd3413eb5912d46301e6d12";
-        packages3d.sha256 =	"04r54zwfyz17w1j7v2hk4dylvvazhivlwkpl0xki1d4vn3w66d9m";
+        templates.hash =	"sha256-dQ95h3wsE/gr3eCiUUDb1bYhvy5MR5BJFIecGTl301c=";
+        footprints.rev =	"1643a594f30d7c28912c19256050e1cb935979c7";
+        footprints.hash =	"sha256-57Vd7nhK7MxXQLCLtHTgfqf1Wp1aT4U1f9kDG8hGO+U=";
+        packages3d.rev =	"e8cbcb1e90d4962ac754faedae43632e3cd3abc9";
+        packages3d.hash =	"sha256-uY+kxUFuZIAwDiES/yz48iGR9Dm+l4auCED8NRtH0Jo=";
       };
     };
   };
