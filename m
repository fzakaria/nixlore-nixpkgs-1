From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] m4ri: 20240729 -> 20250128
Date: Mon, 31 Mar 2025 19:35:38 +0000
Message-ID: <394993.patch.f82496aa9082@nixpkgs.nixlore.dev>
In-Reply-To: <394993@nixpkgs.nixlore.dev>
References: <394993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394993/commits/f82496aa9082ee4497ba4b3283f379d9ee247c3f
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m4/m4ri/package.nix | 38 +++-----------------------------
 1 file changed, 3 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/m4/m4ri/package.nix b/pkgs/by-name/m4/m4ri/package.nix
index ecdaf447b6bb..a7d750da16e6 100644
--- a/pkgs/by-name/m4/m4ri/package.nix
+++ b/pkgs/by-name/m4/m4ri/package.nix
@@ -6,48 +6,16 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "20240729";
+  version = "20250128";
   pname = "m4ri";
 
   src = fetchFromGitHub {
     owner = "malb";
     repo = "m4ri";
-    # 20240729 has a broken m4ri.pc file, fixed in the next commit.
-    # TODO: remove if on update
-    rev =
-      if version == "20240729" then "775189bfea96ffaeab460513413fcf4fbcd64392" else "release-${version}";
-    hash = "sha256-untwo0go8O8zNO0EyZ4n/n7mngSXLr3Z/FSkXA8ptnU=";
+    rev = version;
+    hash = "sha256-YoCTI4dLy95xuRJyNugIzGxE40B9pCWxRQtsyS/1Pds=";
   };
 
-  # based on the list in m4/m4_ax_ext.m4
-  configureFlags = builtins.map (s: "ax_cv_have_${s}_cpu_ext=no") (
-    [
-      "sha"
-      "xop"
-    ]
-    ++ lib.optional (!stdenv.hostPlatform.sse3Support) "sse3"
-    ++ lib.optional (!stdenv.hostPlatform.ssse3Support) "ssse3"
-    ++ lib.optional (!stdenv.hostPlatform.sse4_1Support) "sse41"
-    ++ lib.optional (!stdenv.hostPlatform.sse4_2Support) "sse42"
-    ++ lib.optional (!stdenv.hostPlatform.sse4_aSupport) "sse4a"
-    ++ lib.optional (!stdenv.hostPlatform.aesSupport) "aes"
-    ++ lib.optional (!stdenv.hostPlatform.avxSupport) "avx"
-    ++ lib.optional (!stdenv.hostPlatform.fmaSupport) "fma3"
-    ++ lib.optional (!stdenv.hostPlatform.fma4Support) "fma4"
-    ++ lib.optional (!stdenv.hostPlatform.avx2Support) "avx2"
-    ++ lib.optionals (!stdenv.hostPlatform.avx512Support) [
-      "avx512f"
-      "avx512cd"
-      "avx512pf"
-      "avx512er"
-      "avx512vl"
-      "avx512bw"
-      "avx512dq"
-      "avx512ifma"
-      "avx512vbmi"
-    ]
-  );
-
   doCheck = true;
 
   nativeBuildInputs = [
