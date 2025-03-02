From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncterm: 1.1 -> 1.6
Date: Sun, 02 Mar 2025 14:41:28 +0000
Message-ID: <386390.patch.7834e70bf1ce@nixpkgs.nixlore.dev>
In-Reply-To: <386390@nixpkgs.nixlore.dev>
References: <386390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386390/commits/7834e70bf1cedc85414766ba25ee3448121806d4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncterm/package.nix | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/sy/syncterm/package.nix b/pkgs/by-name/sy/syncterm/package.nix
index 12aff4b8ccb2..56d9c232aa05 100644
--- a/pkgs/by-name/sy/syncterm/package.nix
+++ b/pkgs/by-name/sy/syncterm/package.nix
@@ -14,22 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "syncterm";
-  version = "1.1";
+  version = "1.6";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}-src.tgz";
-    sha256 = "19m76bisipp1h3bc8mbq83b851rx3lbysxb0azpbr5nbqr2f8xyi";
+    url = "mirror://sourceforge/syncterm/syncterm-${version}-src.tgz";
+    hash = "sha256-eeOuQ9OfmKWSJo/0AJQJTaYqpYe1uSXmt0WdZqXRHUk=";
   };
 
-  patches = [
-    # Cherry-picks from the upstream Synchronet tree, removing calls to `pthread_yield`.
-    # See upstream issue: https://gitlab.synchro.net/main/sbbs/-/issues/299
-    (fetchpatch {
-      url = "https://gitlab.synchro.net/main/sbbs/-/commit/851627df99f48d8eaad33d3a98ef309b4371f359.patch";
-      hash = "sha256-DbFAeJnrwFyfEpZgZFN8etqX6vQ3ca2TJwaqp0aHeo4=";
-    })
-    ./0001-use-sched-yield-53264f2b.patch
-  ];
   # We can't use sourceRoot, as the cherry-picked patches apply to files outside of it.
   postPatch = ''cd src/syncterm'';
 
@@ -44,6 +35,7 @@ stdenv.mkDerivation rec {
     ++ (lib.optionals stdenv.hostPlatform.isLinux [
       "-DUSE_ALSA_SOUND" # Don't use OSS for beeps.
     ]);
+
   makeFlags = [
     "PREFIX=$(out)"
     "RELEASE=1"
@@ -66,15 +58,15 @@ stdenv.mkDerivation rec {
     SDL2
   ]; # Both of these are dlopen()'ed at runtime.
 
-  meta = with lib; {
+  meta = {
     # error: unsupported option '-fsanitize=safe-stack' for target 'x86_64-apple-darwin'
     broken =
       (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) || stdenv.hostPlatform.isDarwin;
     homepage = "https://syncterm.bbsdev.net/";
     description = "BBS terminal emulator";
     mainProgram = "syncterm";
-    maintainers = with maintainers; [ embr ];
-    platforms = platforms.unix;
-    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ embr ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Plus;
   };
 }
