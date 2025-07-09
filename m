From: "Nathan W" <nathan@frcv.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Cleanup installShellCompletion suggestion
Date: Wed, 09 Jul 2025 17:53:54 +0000
Message-ID: <423851.patch.7aab529be764@nixpkgs.nixlore.dev>
In-Reply-To: <423851@nixpkgs.nixlore.dev>
References: <423851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423851/commits/7aab529be764de0ca61e438e598f3a595167d282
X-GitHub-Login: itsamenathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/as/asdf-vm/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/as/asdf-vm/package.nix b/pkgs/by-name/as/asdf-vm/package.nix
index 46d0402c6455..d2e64fac46b8 100644
--- a/pkgs/by-name/as/asdf-vm/package.nix
+++ b/pkgs/by-name/as/asdf-vm/package.nix
@@ -44,15 +44,11 @@ buildGoModule rec {
         mkdir -p $out/share/completions
 
         # Generate completions using the built asdf binary
-        $out/bin/asdf completion bash > $out/share/completions/asdf.bash || true
-        $out/bin/asdf completion zsh > $out/share/completions/_asdf || true
-        $out/bin/asdf completion fish > $out/share/completions/asdf.fish || true
-
-        # Install completions to standard locations
+'' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
         installShellCompletion --cmd asdf \
-          --bash $out/share/completions/asdf.bash \
-          --zsh $out/share/completions/_asdf \
-          --fish $out/share/completions/asdf.fish
+          --bash <($out/bin/asdf completion bash) \
+          --fish <($out/bin/asdf completion fish) \
+          --zsh <($out/bin/asdf completion zsh)
   '';
 
   meta = with lib; {
