From: "Yechiel Worenklein" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-cli: add zsh completion
Date: Tue, 20 May 2025 00:13:57 +0000
Message-ID: <408901.patch.c5d3a384d4a4@nixpkgs.nixlore.dev>
In-Reply-To: <408901@nixpkgs.nixlore.dev>
References: <408901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408901/commits/c5d3a384d4a4a52857a38d537ca40b1e16dc0b54
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0200335e087166b94428b314ec56e77785aad4cf)
---
 pkgs/by-name/bi/bitwarden-cli/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
index 5005965cd286..ec936f6a3a8b 100644
--- a/pkgs/by-name/bi/bitwarden-cli/package.nix
+++ b/pkgs/by-name/bi/bitwarden-cli/package.nix
@@ -74,12 +74,16 @@ buildNpmPackage rec {
     shopt -u globstar
   '';
 
-  postInstall = ''
-    # The @bitwarden modules are actually npm workspaces inside the source tree, which
-    # leave dangling symlinks behind. They can be safely removed, because their source is
-    # bundled via webpack and thus not needed at run-time.
-    rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/{@bitwarden,.bin}
-  '';
+  postInstall =
+    ''
+      # The @bitwarden modules are actually npm workspaces inside the source tree, which
+      # leave dangling symlinks behind. They can be safely removed, because their source is
+      # bundled via webpack and thus not needed at run-time.
+      rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/{@bitwarden,.bin}
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd bw --zsh <($out/bin/bw completion --shell zsh)
+    '';
 
   passthru = {
     tests = {
