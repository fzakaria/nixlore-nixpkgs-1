From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] fish: generate the documentation from source
Date: Sat, 21 Dec 2024 22:39:01 +0000
Message-ID: <367229.patch.add1bd103248@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229/commits/add1bd10324824a49ccb91fc12de5f6e4259482f
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index ece968fd8d05..5202e3187c9f 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -15,6 +15,7 @@
   libiconv,
   pcre2,
   pkg-config,
+  sphinx,
   gettext,
   ncurses,
   python3,
@@ -25,6 +26,7 @@
   rustc,
   rustPlatform,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 
   # used to generate autocompletions from manpages and for configuration editing in the browser
   usePython ? true,
@@ -216,8 +218,6 @@ let
         # tests/checks/complete.fish
         sed -i 's|/bin/ls|${lib.getExe' coreutils "ls"}|' tests/checks/complete.fish
 
-        sed -i 's|/bin/ls|${coreutils}/bin/ls|' tests/checks/complete.fish
-
         # pexpect tests are flaky
         # See https://github.com/fish-shell/fish-shell/issues/8789
         rm tests/pexpects/exit_handlers.py
@@ -242,7 +242,9 @@ let
       "out"
       "doc"
     ];
+
     strictDeps = true;
+
     nativeBuildInputs = [
       cargo
       cmake
@@ -251,6 +253,8 @@ let
       pkg-config
       rustc
       rustPlatform.cargoSetupHook
+      # Avoid warnings when building the manpages about HOME not being writable
+      writableTmpDirAsHomeHook
     ];
 
     buildInputs = [
@@ -302,6 +306,7 @@ let
         glibcLocales
         (python3.withPackages (ps: [ ps.pexpect ]))
         procps
+        sphinx
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # For the getconf command, used in default-setup-path.fish
