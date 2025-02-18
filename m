From: "iosmanthus" <myosmanthustree@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] follow: 0.2.0-beta.2 -> 0.3.7
Date: Tue, 18 Feb 2025 08:29:29 +0000
Message-ID: <383051.patch.434c4f720809@nixpkgs.nixlore.dev>
In-Reply-To: <383051@nixpkgs.nixlore.dev>
References: <383051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383051/commits/434c4f720809cc3654cfb0214f48187c719efebc
X-GitHub-Login: iosmanthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: iosmanthus <myosmanthustree@gmail.com>
---
 pkgs/by-name/fo/follow/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fo/follow/package.nix b/pkgs/by-name/fo/follow/package.nix
index fed49a03069b..c942a2e62d71 100644
--- a/pkgs/by-name/fo/follow/package.nix
+++ b/pkgs/by-name/fo/follow/package.nix
@@ -12,13 +12,13 @@
 stdenv.mkDerivation rec {
   pname = "follow";
 
-  version = "0.2.0-beta.2";
+  version = "0.3.7";
 
   src = fetchFromGitHub {
     owner = "RSSNext";
     repo = "Follow";
     rev = "v${version}";
-    hash = "sha256-7KSPZj9QG6zksji/eY8jczBDHr/9tStlw26LKVqXTAw=";
+    hash = "sha256-TPzrQo6214fXQmF45p5agQ1zqLYzpmMpYb89ASPsWio=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
-    hash = "sha256-FzMjN0rIjYxexf6tix4qi3mnuPkadjKihhN0Pj5y2nU=";
+    hash = "sha256-xNGLYzEz1G5sZSqmji+ItJ9D1vvZcwkkygnDeuypcIM=";
   };
 
   env = {
@@ -38,11 +38,10 @@ stdenv.mkDerivation rec {
 
     # This environment variables inject the production Vite config at build time.
     # Copy from:
-    # 1. https://github.com/RSSNext/Follow/blob/v0.2.0-beta.2/.github/workflows/build.yml#L18
+    # 1. https://github.com/RSSNext/Follow/blob/v0.3.7/.github/workflows/build.yml#L18
     # 2. And logs in the corresponding GitHub Actions: https://github.com/RSSNext/Follow/actions/workflows/build.yml
     VITE_WEB_URL = "https://app.follow.is";
     VITE_API_URL = "https://api.follow.is";
-    VITE_IMGPROXY_URL = "https://thumbor.follow.is";
     VITE_SENTRY_DSN = "https://e5bccf7428aa4e881ed5cb713fdff181@o4507542488023040.ingest.us.sentry.io/4507570439979008";
     VITE_OPENPANEL_CLIENT_ID = "0e477ab4-d92d-4d6e-b889-b09d86ab908e";
     VITE_OPENPANEL_API_URL = "https://openpanel.follow.is/api";
@@ -57,6 +56,8 @@ stdenv.mkDerivation rec {
     };
   };
 
+  dontCheckForBrokenSymlinks = true;
+
   desktopItem = makeDesktopItem {
     name = "follow";
     desktopName = "Follow";
