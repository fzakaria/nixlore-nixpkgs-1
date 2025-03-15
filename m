From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustPlatform.importCargoLock: use `cp -L` again, but ignore error
Date: Sat, 15 Mar 2025 16:00:02 +0000
Message-ID: <390171.patch.6be5a5d51ed9@nixpkgs.nixlore.dev>
In-Reply-To: <390171@nixpkgs.nixlore.dev>
References: <390171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390171/commits/6be5a5d51ed90c7d9b189b07561d21108d95f468
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We accidentally broke the dereferencing logic of copying in https://github.com/NixOS/nixpkgs/pull/379049

The new solution is just to revert back to using `cp -L` but to also ignore the
non-zero exit code with the || operator
---
 pkgs/build-support/rust/import-cargo-lock.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index 2213a24183f0..682870df8bb2 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -195,7 +195,7 @@ let
         echo Found crate ${pkg.name} at $crateCargoTOML
         tree=$(dirname $crateCargoTOML)
 
-        ${python3Packages.python.interpreter} -c 'import sys, shutil; shutil.copytree(sys.argv[1], sys.argv[2], ignore_dangling_symlinks=True)' "$tree" "$out"
+        cp -prvL "$tree" "$out" || echo "Warning: certain files couldn't be copied!" >&2
         chmod u+w $out
 
         if grep -q workspace "$out/Cargo.toml"; then
