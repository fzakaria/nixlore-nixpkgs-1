From: "dylan madisetti" <dylan@madisetti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.importCargoLock: prevent failure linking to crates that have already been specified (but potentially at a different version)
Date: Thu, 08 May 2025 07:54:06 +0000
Message-ID: <405158.patch.f00717a685f4@nixpkgs.nixlore.dev>
In-Reply-To: <405158@nixpkgs.nixlore.dev>
References: <405158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405158/commits/f00717a685f415a26964a64260c58d191b00f5d5
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/import-cargo-lock.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index d63cfb8c52b9..65b69dd70914 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -304,9 +304,6 @@ let
             done
 
             for crate in ${toString depCrates}; do
-              # Link the crate directory, removing the output path hash from the destination.
-              ln -s "$crate" $out/$(basename "$crate" | cut -c 34-)
-
               if [ -e "$crate/.cargo-config" ]; then
                 key=$(sed 's/\[source\."\(.*\)"\]/\1/; t; d' < "$crate/.cargo-config")
                 if [[ -z ''${keysSeen[$key]} ]]; then
@@ -314,6 +311,17 @@ let
                   cat "$crate/.cargo-config" >> $out/.cargo/config.toml
                 fi
               fi
+              # In monorepos, it's possible to have multiple crates with the
+              # same name, pointing at potentially different versions. As such,
+              # link the only top definition, but collect config from all (done
+              # above).
+              outCrate=$out/$(basename "$crate" | cut -c 34-)
+              if [ -e $outCrate ]; then
+                echo "Warning: $outCrate already exists, not overwriting it"
+                continue
+              fi
+              # Link the first crate directory, with a clean output path
+              ln -s "$crate" $outCrate
             done
       '';
 in
