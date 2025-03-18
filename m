From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] googler: drop
Date: Tue, 18 Mar 2025 17:33:48 +0000
Message-ID: <391023.patch.dff8e834a006@nixpkgs.nixlore.dev>
In-Reply-To: <391023@nixpkgs.nixlore.dev>
References: <391023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391023/commits/dff8e834a006b9e8c976971e67a3248b399f4cc6
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/googler/default.nix | 43 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/misc/googler/default.nix

diff --git a/pkgs/applications/misc/googler/default.nix b/pkgs/applications/misc/googler/default.nix
deleted file mode 100644
index 436366bfbeb3..000000000000
--- a/pkgs/applications/misc/googler/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  python,
-  installShellFiles,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "googler";
-  version = "4.3.2";
-
-  src = fetchFromGitHub {
-    owner = "jarun";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-PgWg396AQ15CAnfTXGDpSg1UXx7mNCtknEjJd/KV4MU=";
-  };
-
-  buildInputs = [ python ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  postInstall = ''
-    installShellCompletion --bash --name googler.bash auto-completion/bash/googler-completion.bash
-    installShellCompletion --fish auto-completion/fish/googler.fish
-    installShellCompletion --zsh auto-completion/zsh/_googler
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/jarun/googler";
-    description = "Google Search, Google Site Search, Google News from the terminal";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      koral
-      Br1ght0ne
-    ];
-    platforms = python.meta.platforms;
-    mainProgram = "googler";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d007fa62b3e7..72f7ad96e985 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -749,6 +749,7 @@ mapAliases {
 
   go-thumbnailer = thud; # Added 2023-09-21
   go-upower-notify = upower-notify; # Added 2024-07-21
+  googler = throw "'googler' has been removed, as it no longer works and is abandoned upstream"; # Added 2025-04-01
   gpicview = throw "'gpicview' has been removed due to lack of maintenance upstream and depending on gtk2. Consider using 'loupe', 'gthumb' or 'image-roll' instead"; # Added 2024-09-15
   gprbuild-boot = gnatPackages.gprbuild-boot; # Added 2024-02-25;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5e04f33882e..f2abb8a327f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14383,10 +14383,6 @@ with pkgs;
 
   inherit (ocamlPackages) google-drive-ocamlfuse;
 
-  googler = callPackage ../applications/misc/googler {
-    python = python3;
-  };
-
   gqrx = qt6Packages.callPackage ../applications/radio/gqrx { };
   gqrx-portaudio = qt6Packages.callPackage ../applications/radio/gqrx {
     portaudioSupport = true;
