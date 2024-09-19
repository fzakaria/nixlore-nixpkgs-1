From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xen: move from xen.org to xenproject.org
Date: Thu, 19 Sep 2024 00:24:15 +0000
Message-ID: <342915.patch.29c672a6838e@nixpkgs.nixlore.dev>
In-Reply-To: <342915@nixpkgs.nixlore.dev>
References: <342915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342915/commits/29c672a6838e7f154636483ca8947676e31bfa53
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xenproject.org is the Xen Project's official domain. xen.org is
deprecated and we should avoid referring to Xen as just "xen" whenever
possible, due to a messy legal history with Citrix.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../virtualization/xen/generic/default.nix             |  8 ++++----
 pkgs/applications/virtualization/xen/update.sh         | 10 +++++-----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index e726e7034d0f..c81a13daa99a 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -120,7 +120,7 @@ let
     lib.attrsets.optionalAttrs withInternalQEMU {
       qemu = {
         src = fetchgit {
-          url = "https://xenbits.xen.org/git-http/qemu-xen.git";
+          url = "https://xenbits.xenproject.org/git-http/qemu-xen.git";
           fetchSubmodules = true;
           inherit (pkg.qemu) rev hash;
         };
@@ -131,7 +131,7 @@ let
     // lib.attrsets.optionalAttrs withInternalSeaBIOS {
       seaBIOS = {
         src = fetchgit {
-          url = "https://xenbits.xen.org/git-http/seabios.git";
+          url = "https://xenbits.xenproject.org/git-http/seabios.git";
           inherit (pkg.seaBIOS) rev hash;
         };
         patches = lib.lists.optionals (lib.attrsets.hasAttrByPath [
@@ -143,7 +143,7 @@ let
     // lib.attrsets.optionalAttrs withInternalOVMF {
       ovmf = {
         src = fetchgit {
-          url = "https://xenbits.xen.org/git-http/ovmf.git";
+          url = "https://xenbits.xenproject.org/git-http/ovmf.git";
           fetchSubmodules = true;
           inherit (pkg.ovmf) rev hash;
         };
@@ -327,7 +327,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Main Xen source.
   src = fetchgit {
-    url = "https://xenbits.xen.org/git-http/xen.git";
+    url = "https://xenbits.xenproject.org/git-http/xen.git";
     inherit (pkg.xen) rev hash;
   };
 
diff --git a/pkgs/applications/virtualization/xen/update.sh b/pkgs/applications/virtualization/xen/update.sh
index 6ac8ba5a825c..a7318aef0324 100755
--- a/pkgs/applications/virtualization/xen/update.sh
+++ b/pkgs/applications/virtualization/xen/update.sh
@@ -22,7 +22,7 @@ userInputFingerprint=${userInputFingerprint:-"23E3222C145F4475FA8060A783FE14C957
 
 # Clone xen.git.
 echo -e "Cloning \e[1;34mxen.git\e[0m..."
-git clone --quiet https://xenbits.xen.org/git-http/xen.git /tmp/xenUpdateScript/xen
+git clone --quiet https://xenbits.xenproject.org/git-http/xen.git /tmp/xenUpdateScript/xen
 cd /tmp/xenUpdateScript/xen
 
 # Get list of versions and branches.
@@ -68,22 +68,22 @@ for version in "${supportedVersions[@]}"; do
     # Use `nix-prefetch-git` to fetch `rev`s and `hash`es.
     echo "Pre-fetching sources and determining hashes..."
     echo -e -n "  \e[1;32mXen\e[0m..."
-    fetchXen=$(nix-prefetch-git --url https://xenbits.xen.org/git-http/xen.git --rev RELEASE-"$version" --quiet)
+    fetchXen=$(nix-prefetch-git --url https://xenbits.xenproject.org/git-http/xen.git --rev RELEASE-"$version" --quiet)
     finalVersion="$(echo "$fetchXen" | tr ', ' '\n ' | grep -ie rev | sed s/'  "rev": "'//g | sed s/'"'//g)"
     hash="$(echo "$fetchXen" | tr ', ' '\n ' | grep -ie hash | sed s/'  "hash": "'//g | sed s/'"'//g)"
     echo "done!"
     echo -e -n "  \e[1;36mQEMU\e[0m..."
-    fetchQEMU=$(nix-prefetch-git --url https://xenbits.xen.org/git-http/qemu-xen.git --rev "$qemuVersion" --quiet --fetch-submodules)
+    fetchQEMU=$(nix-prefetch-git --url https://xenbits.xenproject.org/git-http/qemu-xen.git --rev "$qemuVersion" --quiet --fetch-submodules)
     finalQEMUVersion="$(echo "$fetchQEMU" | tr ', ' '\n ' | grep -ie rev | sed s/'  "rev": "'//g | sed s/'"'//g)"
     qemuHash="$(echo "$fetchQEMU" | tr ', ' '\n ' | grep -ie hash | sed s/'  "hash": "'//g | sed s/'"'//g)"
     echo "done!"
     echo -e -n "  \e[1;36mSeaBIOS\e[0m..."
-    fetchSeaBIOS=$(nix-prefetch-git --url https://xenbits.xen.org/git-http/seabios.git --rev "$seaBIOSVersion" --quiet)
+    fetchSeaBIOS=$(nix-prefetch-git --url https://xenbits.xenproject.org/git-http/seabios.git --rev "$seaBIOSVersion" --quiet)
     finalSeaBIOSVersion="$(echo "$fetchSeaBIOS" | tr ', ' '\n ' | grep -ie rev | sed s/'  "rev": "'//g | sed s/'"'//g)"
     seaBIOSHash="$(echo "$fetchSeaBIOS" | tr ', ' '\n ' | grep -ie hash | sed s/'  "hash": "'//g | sed s/'"'//g)"
     echo "done!"
     echo -e -n "  \e[1;36mOVMF\e[0m..."
-    ovmfHash="$(nix-prefetch-git --url https://xenbits.xen.org/git-http/ovmf.git --rev "$ovmfVersion" --quiet --fetch-submodules | grep -ie hash | sed s/'  "hash": "'//g | sed s/'",'//g)"
+    ovmfHash="$(nix-prefetch-git --url https://xenbits.xenproject.org/git-http/ovmf.git --rev "$ovmfVersion" --quiet --fetch-submodules | grep -ie hash | sed s/'  "hash": "'//g | sed s/'",'//g)"
     echo "done!"
     echo -e -n "  \e[1;36miPXE\e[0m..."
     ipxeHash="$(nix-prefetch-git --url https://github.com/ipxe/ipxe.git --rev "$ipxeVersion" --quiet | grep -ie hash | sed s/'  "hash": "'//g | sed s/'",'//g)"
