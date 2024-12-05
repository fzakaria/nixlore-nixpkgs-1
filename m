From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] mmseqs2: refactor
Date: Thu, 05 Dec 2024 10:50:24 +0000
Message-ID: <362040.patch.1681591eda56@nixpkgs.nixlore.dev>
In-Reply-To: <362040@nixpkgs.nixlore.dev>
References: <362040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362040/commits/1681591eda561f10e015d8ac9f6187c6ea891dfe
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/mmseqs2/default.nix       | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/biology/mmseqs2/default.nix b/pkgs/applications/science/biology/mmseqs2/default.nix
index 220820c27bf0..35ae0d194992 100644
--- a/pkgs/applications/science/biology/mmseqs2/default.nix
+++ b/pkgs/applications/science/biology/mmseqs2/default.nix
@@ -15,15 +15,15 @@
   bzip2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mmseqs2";
   version = "16-747c6";
 
   src = fetchFromGitHub {
     owner = "soedinglab";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-O7tx+gdVAmZLihPnWSo9RWNVzfPjI61LGY/XeaGHrI0=";
+    repo = "mmseqs2";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-O7tx+gdVAmZLihPnWSo9RWNVzfPjI61LGY/XeaGHrI0=";
   };
 
   nativeBuildInputs = [
@@ -32,10 +32,12 @@ stdenv.mkDerivation rec {
     perl
     installShellFiles
   ];
-  cmakeFlags =
-    lib.optional enableAvx2 "-DHAVE_AVX2=1"
-    ++ lib.optional enableSse4_1 "-DHAVE_SSE4_1=1"
-    ++ lib.optional enableMpi "-DHAVE_MPI=1";
+
+  cmakeFlags = [
+    (lib.cmakeBool "HAVE_AVX2" enableAvx2)
+    (lib.cmakeBool "HAVE_SSE4_1" enableSse4_1)
+    (lib.cmakeBool "HAVE_MPI" enableMpi)
+  ];
 
   buildInputs =
     lib.optionals stdenv.cc.isClang [
@@ -58,4 +60,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ natsukium ];
     platforms = platforms.unix;
   };
-}
+})
