From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _2048-cli{,-curses,-terminal}: drop
Date: Sat, 07 Jun 2025 02:28:11 +0000
Message-ID: <414622.patch.c0ffafcd5611@nixpkgs.nixlore.dev>
In-Reply-To: <414622@nixpkgs.nixlore.dev>
References: <414622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414622/commits/c0ffafcd5611401af2a54fed8e475c1262cc2d29
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/2048-cli/default.nix | 65 ---------------------------------
 pkgs/top-level/aliases.nix      |  3 ++
 pkgs/top-level/all-packages.nix |  4 --
 3 files changed, 3 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/games/2048-cli/default.nix

diff --git a/pkgs/games/2048-cli/default.nix b/pkgs/games/2048-cli/default.nix
deleted file mode 100644
index 78710ceb53b7..000000000000
--- a/pkgs/games/2048-cli/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gettext,
-  installShellFiles,
-  ncurses,
-  ui ? "terminal",
-}:
-
-assert lib.elem ui [
-  "terminal"
-  "curses"
-];
-stdenv.mkDerivation (finalAttrs: {
-  pname = "2048-cli";
-  version = "unstable-2019-12-10";
-
-  src = fetchFromGitHub {
-    owner = "tiehuis";
-    repo = "2048-cli";
-    rev = "67439255df7d4f70209ca628d65128cd41d33e8d";
-    hash = "sha256-U7g2wCZgR7Lp/69ktQIZZ1cScll2baCequemTl3Mc3I=";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace "-lcurses" "-lncurses"
-  '';
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  buildInputs = [
-    gettext
-  ] ++ (lib.optional (ui == "curses") ncurses);
-
-  dontConfigure = true;
-
-  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev gettext}/share/gettext/";
-
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-    ui
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 -t $out/bin 2048
-    installManPage man/2048.6
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/tiehuis/2048-cli";
-    description = "Game 2048 for your Linux terminal";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-    mainProgram = "2048";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 096df1a9a019..56016310ab66 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -224,6 +224,9 @@ mapAliases {
 
   ### _ ###
   _1password = lib.warnOnInstantiate "_1password has been renamed to _1password-cli to better follow upstream name usage" _1password-cli; # Added 2024-10-24
+  _2048-cli = throw "'_2048-cli' has been removed due to archived upstream. Consider using '_2048-in-terminal' instead."; # Added 2025-06-07
+  _2048-cli-curses = throw "'_2048-cli-curses' has been removed due to archived upstream. Consider using '_2048-in-terminal' instead."; # Added 2025-06-07
+  _2048-cli-terminal = throw "'_2048-cli-curses' has been removed due to archived upstream. Consider using '_2048-in-terminal' instead."; # Added 2025-06-07
   _5etools = throw "'_5etools' has been removed, as upstream is in a questionable legal position and the build was broken.";
   "7z2hashcat" =
     throw "'7z2hashcat' has been renamed to '_7z2hashcat' as the former isn't a valid variable name."; # Added 2024-11-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 339dc8a399fe..2a3520db6e25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14790,10 +14790,6 @@ with pkgs;
 
   ### GAMES
 
-  _2048-cli = _2048-cli-terminal;
-  _2048-cli-curses = callPackage ../games/2048-cli { ui = "curses"; };
-  _2048-cli-terminal = callPackage ../games/2048-cli { ui = "terminal"; };
-
   _90secondportraits = callPackage ../games/90secondportraits { love = love_0_10; };
 
   inherit (callPackages ../games/fteqw { })
