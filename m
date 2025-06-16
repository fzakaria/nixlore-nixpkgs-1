From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] naja: drop unneded dependencies
Date: Mon, 16 Jun 2025 12:12:52 +0000
Message-ID: <417226.patch.311aa5d97b32@nixpkgs.nixlore.dev>
In-Reply-To: <417226@nixpkgs.nixlore.dev>
References: <417226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417226/commits/311aa5d97b323beb816c81d93caca49a5bae961a
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naja/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
index 24cf7ee71259..4c2ff3b7218e 100644
--- a/pkgs/by-name/na/naja/package.nix
+++ b/pkgs/by-name/na/naja/package.nix
@@ -8,7 +8,6 @@
   capnproto,
   doxygen,
   flex,
-  libdwarf-lite,
   pkg-config,
   python3,
   tbb_2021_11,
@@ -63,14 +62,11 @@ stdenv.mkDerivation {
     boost
     capnproto # cmake modules
     flex # include dir
-    libdwarf-lite
     tbb_2021_11
     python3
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "CPPTRACE_USE_EXTERNAL_LIBDWARF" true)
-    (lib.cmakeBool "CPPTRACE_USE_EXTERNAL_ZSTD" true)
     # provide correct executables for cross
     (lib.cmakeFeature "Python3_EXECUTABLE" (lib.getExe python3.pythonOnBuildForHost))
     # TODO: remove these once capnp cross is fixed properly
