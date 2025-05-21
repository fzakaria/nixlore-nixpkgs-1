From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] git-annex-utils: drop
Date: Wed, 21 May 2025 16:48:10 +0000
Message-ID: <409481.patch.b12e49a7cf7e@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/b12e49a7cf7e2e2a86dfa93edc3f927e5a619211
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream repositority deleted, unmaintained

(cherry picked from commit b6036a7067185ac78237b0c11a149428237dd423)
---
 pkgs/by-name/gi/git-annex-utils/package.nix | 41 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/gi/git-annex-utils/package.nix

diff --git a/pkgs/by-name/gi/git-annex-utils/package.nix b/pkgs/by-name/gi/git-annex-utils/package.nix
deleted file mode 100644
index a43e778d2b24..000000000000
--- a/pkgs/by-name/gi/git-annex-utils/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  autoconf,
-  automake,
-  libtool,
-  gmp,
-}:
-
-stdenv.mkDerivation {
-  pname = "git-annex-utils";
-  version = "0.04-3-g531bb33";
-  src = fetchgit {
-    url = "http://git.mysteryvortex.com/repositories/git-annex-utils.git";
-    rev = "531bb33";
-    sha256 = "1sv7s2ykc840cjwbfn7ayy743643x9i1lvk4cd55w9l052xvzj65";
-  };
-  nativeBuildInputs = [
-    autoconf
-    automake
-  ];
-  buildInputs = [
-    libtool
-    gmp
-  ];
-  preConfigure = "./autogen.sh";
-
-  meta = {
-    description = "gadu, a du like utility for annexed files";
-    longDescription = ''
-      This is a set of utilities that are handy to use with git-annex repositories.
-      Currently there is only one utility gadu, a du like utility for annexed files.
-    '';
-    homepage = "https://git-annex.mysteryvortex.com/git-annex-utils.html";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ woffs ];
-    mainProgram = "gadu";
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 16d7546d9756..74c08c814b59 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -721,6 +721,7 @@ mapAliases {
   gfortran8 = throw "gfortran8 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-11-20
   gg = go-graft; # Added 2025-03-07
   ghostwriter = makePlasma5Throw "ghostwriter"; # Added 2023-03-18
+  git-annex-utils = throw "'git-annex-utiks' has been removed as it is unmaintained"; # Added 2025-05-18
   git-codeowners = throw "'git-codeowners' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   gmni = throw "gmni has been removed as it is no longer maintained upstream"; # Added 2025-05-02
   gmp5 = throw "'gmp5' has been removed as it is unmaintained. Consider using 'gmp' instead"; # Added 2024-10-28
