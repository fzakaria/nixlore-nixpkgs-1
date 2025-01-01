From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flint3: 3.0.1 -> 3.1.2, import C99 compliance patch
Date: Wed, 01 Jan 2025 15:17:28 +0000
Message-ID: <369978.patch.f65cd8f96e23@nixpkgs.nixlore.dev>
In-Reply-To: <369978@nixpkgs.nixlore.dev>
References: <369978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369978/commits/f65cd8f96e23e62d13f0393663470d03d1717164
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/flint/3.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/flint/3.nix b/pkgs/development/libraries/flint/3.nix
index 2f046777a794..b7bb781363b4 100644
--- a/pkgs/development/libraries/flint/3.nix
+++ b/pkgs/development/libraries/flint/3.nix
@@ -23,11 +23,11 @@ assert
 
 stdenv.mkDerivation rec {
   pname = "flint3";
-  version = "3.0.1";
+  version = "3.1.2";
 
   src = fetchurl {
     url = "https://www.flintlib.org/flint-${version}.tar.gz";
-    sha256 = "sha256-ezEaAFA6hjiB64F32+uEMi8pOZ89fXLzsaTJuh1XlLQ=";
+    sha256 = "sha256-/bOkMaN0ZINKz/O9wUX0/o0PlR3VMnxMb5P0y6xcJwA=";
   };
 
   patches = [
@@ -35,6 +35,12 @@ stdenv.mkDerivation rec {
       url = "https://github.com/flintlib/flint/commit/e7d005c369754243cba32bd782ea2a5fc874fde5.diff";
       hash = "sha256-IqEtYEpNVXfoTeerh/0ig+eDqUpAlGdBB3uO8ShYh3o=";
     })
+    # C99 compliance (avoid using I as identifier): https://github.com/flintlib/flint/pull/2027
+    (fetchpatch {
+      name = "flint3-reserved-identifier.patch";
+      url = "https://github.com/flintlib/flint/commit/b579cdd2d45aa1109a764f6838e9888b937e7ac5.patch";
+      hash = "sha256-8GLlA9ACzzxSiYaxLv9+p0oJA5TS7289b0EyoNcsSaU=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -61,7 +67,9 @@ stdenv.mkDerivation rec {
 
   # We're not using autoreconfHook because flint's bootstrap
   # script calls autoreconf, among other things.
-  preConfigurePhase = ''
+  preConfigure = ''
+    # the following configure.ac fix is only needed for flint 3.1.X
+    sed -i 's/if "$ac_cv_prog_cxx_g" = "yes"/if test "$ac_cv_prog_cxx_g" = "yes"/' configure.ac
     echo "Executing bootstrap.sh"
     ./bootstrap.sh
   '';
