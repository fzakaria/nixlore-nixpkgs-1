From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: useFetchCargoVendor
Date: Tue, 28 Jan 2025 12:47:38 +0000
Message-ID: <377550.patch.668b7e734d63@nixpkgs.nixlore.dev>
In-Reply-To: <377550@nixpkgs.nixlore.dev>
References: <377550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377550/commits/668b7e734d6373350de1466fe9e6272f2ab94391
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo 1.84.0 seems to have changed the output format of cargo vendor
again, once again invalidating fetchCargoTarball FOD hashes.  It's
time to fix this once and for all, switching across the board to
fetchCargoVendor, which is not dependent on cargo vendor's output
format.

Being optimistic that fetchCargoVendor will have resolved the
case-insensitivity issues.
---
 pkgs/by-name/at/atuin/package.nix | 30 ++----------------------------
 1 file changed, 2 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index ba46f7d97944..0de5a7b65d14 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -20,34 +20,8 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-P/q4XYhpXo9kwiltA0F+rQNSlqI+s8TSi5v5lFJWJ/4=";
   };
 
-  # the interim crate contains both README.md and readme.md,
-  # which causes a hash mismatch on systems with a case-insensitive filesystem.
-  # This removes the readme files and updates cargo's checksum file accordingly
-  depsExtraArgs = {
-    nativeBuildInputs = [
-      jq
-      moreutils
-    ];
-
-    postBuild = ''
-      pushd $name/interim
-
-      if [ -e readme.md ]; then
-        rm --force --verbose README.md readme.md
-        jq 'del(.files."README.md") | del(.files."readme.md")' \
-          .cargo-checksum.json -c \
-          | sponge .cargo-checksum.json
-
-        popd
-      else
-        echo "ERROR: the interim crate has been updated"
-        echo "When you see this message, please remove the workaround for the interim crate from the atuin nix expression"
-        exit 1
-      fi
-    '';
-  };
-
-  cargoHash = "sha256-l8DsQwEJZL9kr9UIpZzebDSRYET2WM8VFwk+O1Qk9oQ=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-0KswWFy44ViPHlMCmwgVlDe7diDjLmVUk2517BEMTtk=";
 
   # atuin's default features include 'check-updates', which do not make sense
   # for distribution builds. List all other default features.
