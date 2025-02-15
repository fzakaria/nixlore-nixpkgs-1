From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] man-pages: 6.9.1 -> 6.11
Date: Sat, 15 Feb 2025 18:47:23 +0000
Message-ID: <382390.patch.be2a5c11b6b4@nixpkgs.nixlore.dev>
In-Reply-To: <382390@nixpkgs.nixlore.dev>
References: <382390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382390/commits/be2a5c11b6b4ff4c7d77b2476ee0a5cd18bae248
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-pages/package.nix | 31 ++++++++++++++-------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
index e200c071b97f..294db9387354 100644
--- a/pkgs/by-name/ma/man-pages/package.nix
+++ b/pkgs/by-name/ma/man-pages/package.nix
@@ -7,29 +7,30 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "man-pages";
-  version = "6.9.1";
+  version = "6.11";
 
   src = fetchurl {
-    url = "mirror://kernel/linux/docs/man-pages/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
-    hash = "sha256-4jy6wp8RC6Vx8NqFI+edNzaRRm7X8qMTAXIYF9NFML0=";
+    url = "mirror://kernel/linux/docs/man-pages/man-pages-${finalAttrs.version}.tar.xz";
+    hash = "sha256-3aou2i6NKG++wiHRFfEtP/9dNsxQZs3+zI0koljVixk=";
   };
 
+  dontBuild = true;
+  enableParallelInstalling = true;
+
   makeFlags = [
+    "-R"
+    "VERSION=${finalAttrs.version}"
     "prefix=${placeholder "out"}"
   ];
 
-  dontBuild = true;
-
-  outputDocdev = "out";
-
-  enableParallelInstalling = true;
-
-  postInstall = ''
-    # The manpath executable looks up manpages from PATH. And this package won't
-    # appear in PATH unless it has a /bin folder. Without the change
-    # 'nix-shell -p man-pages' does not pull in the search paths.
-    # See 'man 5 manpath' for the lookup order.
-    mkdir -p $out/bin
+  preConfigure = ''
+    # If not provided externally, the makefile will attempt to determine the
+    # date and time of the release from the Git repository log, which is not
+    # available in the distributed tarball. We therefore supply it from
+    # $SOURCE_DATE_EPOCH, which is based on the most recent modification time
+    # of all source files. Cf.
+    # nixpkgs/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
+    export DISTDATE="$(date --utc --date="@$SOURCE_DATE_EPOCH")"
   '';
 
   passthru.updateScript = directoryListingUpdater {
