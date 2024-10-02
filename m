From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpqxx_6: remove
Date: Wed, 02 Oct 2024 14:01:42 +0000
Message-ID: <345931.patch.d0b5027c4bc0@nixpkgs.nixlore.dev>
In-Reply-To: <345931@nixpkgs.nixlore.dev>
References: <345931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345931/commits/d0b5027c4bc00983f85998379099b431b5ab0aa9
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpqxx/6.nix | 30 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 pkgs/top-level/all-packages.nix          |  1 -
 3 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/development/libraries/libpqxx/6.nix

diff --git a/pkgs/development/libraries/libpqxx/6.nix b/pkgs/development/libraries/libpqxx/6.nix
deleted file mode 100644
index 612a6c204482..000000000000
--- a/pkgs/development/libraries/libpqxx/6.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, postgresql, doxygen, xmlto, python3, gnused }:
-
-stdenv.mkDerivation rec {
-  pname = "libpqxx";
-  version = "6.4.8";
-
-  src = fetchFromGitHub {
-    owner = "jtv";
-    repo = pname;
-    rev = version;
-    hash = "sha256-ybnW9ip1QVadmbYLP+gvo49k9ExHfnsOhSnI6NjsAQk=";
-  };
-
-  nativeBuildInputs = [ gnused python3 ];
-  buildInputs = [ postgresql doxygen xmlto ];
-
-  preConfigure = ''
-    patchShebangs .
-  '';
-
-  configureFlags = [ "--enable-shared" ];
-
-  meta = {
-    description = "C++ library to access PostgreSQL databases";
-    homepage = "https://pqxx.org/development/libpqxx/";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 63585856688c..c614524a9eb1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -827,6 +827,7 @@ mapAliases {
   liblastfm = libsForQt5.liblastfm; # Added 2020-06-14
   libmongo-client = throw "'libmongo-client' has been removed, upstream gone"; # Added 2023-06-22
   liboop = throw "liboop has been removed as it is unmaintained upstream."; # Added 2024-08-14
+  libpqxx_6 = throw "libpqxx_6 has been removed, please use libpqxx"; # Added 2024-10-02
   libpulseaudio-vanilla = libpulseaudio; # Added 2022-04-20
   libquotient = libsForQt5.libquotient; # Added 2023-11-11
   librarian-puppet-go = throw "'librarian-puppet-go' has been removed, as it's upstream is unmaintained"; # Added 2024-06-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e43f384f7b73..812a5a7b4997 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21628,7 +21628,6 @@ with pkgs;
   libpfm = callPackage ../development/libraries/libpfm { };
 
   libpqxx = callPackage ../development/libraries/libpqxx { };
-  libpqxx_6 = callPackage ../development/libraries/libpqxx/6.nix { };
 
   inherit (callPackages ../development/libraries/prometheus-client-c {
     stdenv = gccStdenv; # Required for darwin
