From: "r6t" <git@r6t.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cht-sh: add fish shell support with completions
Date: Thu, 26 Dec 2024 20:27:04 +0000
Message-ID: <368406.patch.1f1f5ec2aa03@nixpkgs.nixlore.dev>
In-Reply-To: <368406@nixpkgs.nixlore.dev>
References: <368406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368406/commits/1f1f5ec2aa03eca7ac5e42547ccd953a5d9095e1
X-GitHub-Login: r6t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cht-sh/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/cht-sh/package.nix b/pkgs/by-name/ch/cht-sh/package.nix
index 0cba6cd2e58c..e8420f86ba84 100644
--- a/pkgs/by-name/ch/cht-sh/package.nix
+++ b/pkgs/by-name/ch/cht-sh/package.nix
@@ -30,9 +30,11 @@ stdenv.mkDerivation {
     install -m755 -D share/cht.sh.txt "$out/bin/cht.sh"
 
     # install shell completion files
-    mkdir -p $out/share/bash-completion/completions $out/share/zsh/site-functions
+    mkdir -p $out/share/bash-completion/completions $out/share/zsh/site-functions $out/share/fish/{vendor_completions.d,vendor_functions.d}
     mv share/bash_completion.txt $out/share/bash-completion/completions/cht.sh
     cp share/zsh.txt $out/share/zsh/site-functions/_cht
+    sed 's/function cheat.sh/function cht.sh/' share/fish.txt > $out/share/fish/vendor_functions.d/cht.sh.fish
+    echo "complete -c cht.sh -xa '(curl -s cheat.sh/:list)'" > $out/share/fish/vendor_completions.d/cht.sh.fish
 
     wrapProgram "$out/bin/cht.sh" \
       --prefix PATH : "${
