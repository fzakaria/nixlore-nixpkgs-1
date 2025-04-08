From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crackxls: drop
Date: Tue, 08 Apr 2025 16:13:35 +0000
Message-ID: <397164.patch.00cd7b75713e@nixpkgs.nixlore.dev>
In-Reply-To: <397164@nixpkgs.nixlore.dev>
References: <397164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397164/commits/00cd7b75713eb8971935de583554353550d1c856
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crackxls/package.nix | 62 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 62 deletions(-)
 delete mode 100644 pkgs/by-name/cr/crackxls/package.nix

diff --git a/pkgs/by-name/cr/crackxls/package.nix b/pkgs/by-name/cr/crackxls/package.nix
deleted file mode 100644
index b14153eb44bc..000000000000
--- a/pkgs/by-name/cr/crackxls/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  pkg-config,
-  autoconf,
-  automake,
-  openssl,
-  libgsf,
-  gmp,
-}:
-
-stdenv.mkDerivation rec {
-
-  pname = "crackxls";
-  version = "0.4";
-
-  src = fetchFromGitHub {
-    owner = "GavinSmith0123";
-    repo = "crackxls2003";
-    rev = "v${version}";
-    sha256 = "0q5jl7hcds3f0rhly3iy4fhhbyh9cdrfaw7zdrazzf1wswwhyssz";
-  };
-
-  patches = [
-    # Pull patch pending upstream inclusion for -fno-common support:
-    #   https://github.com/GavinSmith0123/crackxls2003/pull/3
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/GavinSmith0123/crackxls2003/commit/613d6c1844f76c7b67671aaa265375fed56c2a56.patch";
-      sha256 = "1pk67x67d9wji576mc57z5bzqlf9ygvn9m1z47w12mad7qmj9h1n";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    openssl
-    libgsf
-    gmp
-  ];
-
-  # Avoid "-O5 -march=native"
-  makeFlags = [ "OPTIM_FLAGS=" ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp crackxls2003 $out/bin/
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/GavinSmith0123/crackxls2003/";
-    description = "Used to break the encryption on old Microsoft Excel and Microsoft Word files";
-    mainProgram = "crackxls2003";
-    platforms = platforms.linux;
-    license = licenses.gpl3;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 042b02d713a4..fb20c4f07375 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -445,6 +445,7 @@ mapAliases {
   containerpilot = throw "'containerpilot' has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-06-09
   crack_attack = throw "'crack_attack' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   crackmapexec = throw "'crackmapexec' has been removed as it was unmaintained. Use 'netexec' instead"; # 2024-08-11
+  crackxls = throw "crackxls has been removed due to failing to build and being unmaintained"; # Added 2025-04-08
   critcl = tclPackages.critcl; # Added 2024-10-02
   crunchy-cli = throw "'crunchy-cli' was sunset, see <https://github.com/crunchy-labs/crunchy-cli/issues/362>"; # Added 2025-03-26
   cudaPackages_10_0 = throw "CUDA 10.0 has been removed from Nixpkgs, as it is unmaintained upstream and depends on unsupported compilers"; # Added 2024-11-20
