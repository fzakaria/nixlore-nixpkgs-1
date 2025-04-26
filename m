From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oobicpl: drop
Date: Sat, 26 Apr 2025 08:15:09 +0000
Message-ID: <401969.patch.cd2fa921ee88@nixpkgs.nixlore.dev>
In-Reply-To: <401969@nixpkgs.nixlore.dev>
References: <401969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401969/commits/cd2fa921ee8833071dba2b080cfc66ef52b980ec
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There hasn't been any upstream activity for 15 years.
---
 pkgs/by-name/oo/oobicpl/package.nix | 46 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/oo/oobicpl/package.nix

diff --git a/pkgs/by-name/oo/oobicpl/package.nix b/pkgs/by-name/oo/oobicpl/package.nix
deleted file mode 100644
index c8d5a85b860e..000000000000
--- a/pkgs/by-name/oo/oobicpl/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libminc,
-  bicpl,
-  arguments,
-  pcre-cpp,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "oobicpl";
-  version = "unstable-2020-08-12";
-
-  src = fetchFromGitHub {
-    owner = "BIC-MNI";
-    repo = pname;
-    rev = "a9409da8a5bb4925438f32aff577b6333faec28b";
-    sha256 = "0b4chjhr32wbb1sash8cq1jfnr7rzdq84hif8anlrjqd3l0gw357";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    libminc
-    bicpl
-    arguments
-    pcre-cpp
-  ];
-
-  cmakeFlags = [
-    "-DLIBMINC_DIR=${libminc}/lib/cmake"
-    "-DBICPL_DIR=${bicpl}/lib"
-    "-DARGUMENTS_DIR=${arguments}/lib"
-    "-DOOBICPL_BUILD_SHARED_LIBS=TRUE"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/BIC-MNI/oobicpl";
-    description = "Brain Imaging Centre object-oriented programming library (and tools)";
-    maintainers = with maintainers; [ bcdarwin ];
-    platforms = platforms.unix;
-    license = licenses.free;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ebad76789d55..e3f54761c1d0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1341,6 +1341,7 @@ mapAliases {
   openjdk22_headless = throw "OpenJDK 22 was removed as it has reached its end of life"; # Added 2024-09-24
   jdk22 = throw "OpenJDK 22 was removed as it has reached its end of life"; # Added 2024-09-24
   jdk22_headless = throw "OpenJDK 22 was removed as it has reached its end of life"; # Added 2024-09-24
+  oobicpl = throw "oobicpl was removed as it is unmaintained upstream"; # Added 2025-04-26
   openjfx11 = throw "OpenJFX 11 was removed as it has reached its end of life"; # Added 2024-10-07
   openjfx19 = throw "OpenJFX 19 was removed as it has reached its end of life"; # Added 2024-08-01
   openjfx20 = throw "OpenJFX 20 was removed as it has reached its end of life"; # Added 2024-08-01
