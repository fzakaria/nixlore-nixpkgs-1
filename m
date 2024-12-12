From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] skim: modernize
Date: Thu, 12 Dec 2024 13:42:34 +0000
Message-ID: <364598.patch.6f6c612a0d42@nixpkgs.nixlore.dev>
In-Reply-To: <364598@nixpkgs.nixlore.dev>
References: <364598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364598/commits/6f6c612a0d42ae3f63ac48073f9bf09c31086440
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38383e40957f955e7fcb31a6a4b0f1063b98df9e)
---
 pkgs/by-name/sk/skim/package.nix | 53 +++++++++++++++++++-------------
 1 file changed, 31 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
index 979b011a3544..195f2deb0b69 100644
--- a/pkgs/by-name/sk/skim/package.nix
+++ b/pkgs/by-name/sk/skim/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchCrate,
   installShellFiles,
+  nix-update-script,
+  runtimeShell,
   rustPlatform,
 }:
 
@@ -10,50 +12,57 @@ rustPlatform.buildRustPackage rec {
   pname = "skim";
   version = "0.10.4";
 
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-C2yK+SO8Tpw3BxXXu1jeDzYJ2548RZa7NFWaE0SdNJ0=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
   outputs = [
     "out"
+    "man"
     "vim"
   ];
 
-  cargoHash = "sha256-jBcgoWbmBOgU7M71lr4OXOe2S6NAXl+I8D+ZtT45Vos=";
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-C2yK+SO8Tpw3BxXXu1jeDzYJ2548RZa7NFWaE0SdNJ0=";
+  };
 
   postPatch = ''
     sed -i -e "s|expand('<sfile>:h:h')|'$out'|" plugin/skim.vim
   '';
 
-  postInstall = ''
-    install -D -m 555 bin/sk-tmux -t $out/bin
-
-    install -D -m 444 plugin/skim.vim -t $vim/plugin
-
-    install -D -m 444 shell/* -t $out/share/skim
+  cargoHash = "sha256-jBcgoWbmBOgU7M71lr4OXOe2S6NAXl+I8D+ZtT45Vos=";
 
-    installManPage man/man1/*
+  nativeBuildInputs = [ installShellFiles ];
 
-    cat <<SCRIPT > $out/bin/sk-share
-    #! ${stdenv.shell}
+  postBuild = ''
+    cat <<SCRIPT > sk-share
+    #! ${runtimeShell}
     # Run this script to find the skim shared folder where all the shell
     # integration scripts are living.
     echo $out/share/skim
     SCRIPT
-    chmod +x $out/bin/sk-share
   '';
 
+  postInstall = ''
+    installBin bin/sk-tmux
+    install -D -m 444 plugin/skim.vim -t $vim/plugin
+    install -D -m 444 shell/* -t $out/share/skim
+
+    installBin sk-share
+    installManPage $(find man -type f)
+  '';
+
+  # Doc tests are broken on aarch64
   # https://github.com/lotabout/skim/issues/440
-  doCheck = !stdenv.hostPlatform.isAarch64;
+  cargoTestFlags = lib.optional stdenv.hostPlatform.isAarch64 "--all-targets";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
 
-  meta = with lib; {
+  meta = {
     description = "Command-line fuzzy finder written in Rust";
     homepage = "https://github.com/lotabout/skim";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dywedir ];
+    changelog = "https://github.com/skim-rs/skim/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dywedir ];
     mainProgram = "sk";
   };
 }
