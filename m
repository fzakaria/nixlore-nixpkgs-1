From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] erlang: fix updateScript
Date: Fri, 03 Jan 2025 13:49:09 +0000
Message-ID: <370606.patch.dc45af7adc7b@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/dc45af7adc7b1feea65792d2f92a45c3a0e6501b
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 99ab831a06acf12767c938c57d8bf3d869cd4bb2)
---
 pkgs/development/interpreters/erlang/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 499d3b7f879f..df349d965743 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -250,7 +250,7 @@ stdenv.mkDerivation (
           if [ "$latest" != "${version}" ]; then
             nixpkgs="$(git rev-parse --show-toplevel)"
             nix_file="$nixpkgs/pkgs/development/interpreters/erlang/${major}.nix"
-            update-source-version ${baseName}R${major} "$latest" --version-key=version --print-changes --file="$nix_file"
+            update-source-version ${baseName}_${major} "$latest" --version-key=version --print-changes --file="$nix_file"
           else
             echo "${baseName}R${major} is already up-to-date"
           fi
