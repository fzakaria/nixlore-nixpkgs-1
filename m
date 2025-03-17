From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] run-scaled: remove
Date: Mon, 17 Mar 2025 10:16:35 +0000
Message-ID: <390627.patch.800fced82370@nixpkgs.nixlore.dev>
In-Reply-To: <390627@nixpkgs.nixlore.dev>
References: <390627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390627/commits/800fced82370bc6ccbfda79386d9c00b6f0a603a
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/run-scaled/package.nix | 45 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/ru/run-scaled/package.nix

diff --git a/pkgs/by-name/ru/run-scaled/package.nix b/pkgs/by-name/ru/run-scaled/package.nix
deleted file mode 100644
index fb86a8514c78..000000000000
--- a/pkgs/by-name/ru/run-scaled/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  bc,
-  xorgserver,
-  xpra,
-  xrandr,
-}:
-
-stdenv.mkDerivation {
-  version = "unstable-2018-06-03";
-  pname = "run-scaled";
-
-  src = fetchFromGitHub {
-    owner = "kaueraal";
-    repo = "run_scaled";
-    rev = "fa71b3c17e627a96ff707ad69f1def5361f2245c";
-    sha256 = "1ma4ax7ydq4xvyzrc4zapihmf7v3d9zl9mbi8bgpps7nlgz544ys";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp run_scaled $out/bin
-    wrapProgram $out/bin/run_scaled --prefix PATH ":" \
-      ${lib.makeBinPath [
-        bc
-        xorgserver
-        xpra
-        xrandr
-      ]}
-  '';
-
-  meta = with lib; {
-    description = "Run an X application scaled via xpra";
-    homepage = "https://github.com/kaueraal/run_scaled";
-    maintainers = [ maintainers.snaar ];
-    license = licenses.bsd3;
-    platforms = platforms.unix;
-    mainProgram = "run_scaled";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c04c8484cb7f..f5095750d535 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1348,6 +1348,7 @@ mapAliases {
   rtx = mise; # Added 2024-01-05
   runCommandNoCC = runCommand;
   runCommandNoCCLocal = runCommandLocal;
+  run-scaled = throw "run-scaled has been removed due to being deprecated. Consider using run_scaled from 'xpra' instead"; # Added 2025-03-17
   rust-synapse-state-compress = rust-synapse-compress-state;
   rustc-wasm32 = rustc; # Added 2023-12-01
   rustfilt = throw "'rustfilt' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
