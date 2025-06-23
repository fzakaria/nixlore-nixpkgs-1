From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] gn: make src version overridable
Date: Mon, 23 Jun 2025 18:19:10 +0000
Message-ID: <419337.patch.e2e3860a2033@nixpkgs.nixlore.dev>
In-Reply-To: <419337@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337/commits/e2e3860a20336ef1a55a530425348def3b54ff5b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emilylange <git@emilylange.de>
Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/gn/gn/package.nix | 18 +++++++++++++-----
 pkgs/by-name/gn/gn/update.sh   |  2 +-
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 65e7f997ed4f..752ada43ae1b 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -5,19 +5,27 @@
   cctools,
   ninja,
   python3,
+
+  # Note: Please use the recommended version for Chromium stable, i.e. from
+  # <nixpkgs>/pkgs/applications/networking/browsers/chromium/info.json
+  version ?
+    # This is a workaround for update-source-version to be able to update this
+    let
+      _version = "0-unstable-2025-04-28";
+    in
+    _version,
+  rev ? "85cc21e94af590a267c1c7a47020d9b420f8a033",
+  hash ? "sha256-SYpWYvGGNLMZPR1LdKKgubbv+4QcxRw8EYp7cNI5wQQ=",
 }:
 
 stdenv.mkDerivation {
   pname = "gn";
-  version = "0-unstable-2025-04-28";
+  inherit version;
 
   src = fetchgit {
     # Note: The TAR-Archives (+archive/${rev}.tar.gz) are not deterministic!
     url = "https://gn.googlesource.com/gn";
-    # Note: Please use the recommended version for Chromium stable, i.e. from
-    # <nixpkgs>/pkgs/applications/networking/browsers/chromium/info.json
-    rev = "85cc21e94af590a267c1c7a47020d9b420f8a033";
-    hash = "sha256-SYpWYvGGNLMZPR1LdKKgubbv+4QcxRw8EYp7cNI5wQQ=";
+    inherit rev hash;
     leaveDotGit = true;
     deepClone = true;
     postFetch = ''
diff --git a/pkgs/by-name/gn/gn/update.sh b/pkgs/by-name/gn/gn/update.sh
index e6a498fd2778..692426e8f149 100755
--- a/pkgs/by-name/gn/gn/update.sh
+++ b/pkgs/by-name/gn/gn/update.sh
@@ -18,4 +18,4 @@ commit_time=$(
 commit_date=$(TZ= date --date "$commit_time" --iso-8601)
 version="0-unstable-$commit_date"
 
-update-source-version --rev="$rev" --version-key="version" "gn" "$version"
+update-source-version --rev="$rev" --version-key="_version" "gn" "$version"
