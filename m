From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Remove the second call to deno cache
Date: Wed, 10 Jul 2024 02:53:50 +0000
Message-ID: <326003.patch.cb3b2c6b114f@nixpkgs.nixlore.dev>
In-Reply-To: <326003@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003/commits/cb3b2c6b114f44f1dc85bda4ce6dc3d9cddfc2f4
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/fetchDenoDeps.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/deno/fetchDenoDeps.nix b/pkgs/build-support/deno/fetchDenoDeps.nix
index fd09b5575b4f..0a5fa499e849 100644
--- a/pkgs/build-support/deno/fetchDenoDeps.nix
+++ b/pkgs/build-support/deno/fetchDenoDeps.nix
@@ -145,11 +145,12 @@ stdenvNoCC.mkDerivation (
 
         export LOCKFILE_HASH=$(sha256sum "$implicitDenoLock" | cut -d' ' -f1)
 
-        # This fun dance, makes the cache command run twice, because the DENO_DIR is not reproducible otherwise
-        deno cache $DENO_FLAGS --vendor --node-modules-dir "$mainScript"
-        rm -rf deno
-        mkdir deno
         deno cache $DENO_FLAGS --vendor --node-modules-dir "$mainScript"
+        # # This fun dance, makes the cache command run a second time, because the DENO_DIR is not reproducible otherwise.
+        # # We dont need it for now, because we only take the relevant files from the DENO_DIR
+        # rm -rf deno
+        # mkdir deno
+        # deno cache $DENO_FLAGS --vendor --node-modules-dir "$mainScript"
 
         LOCKFILE_HASH_AFTER=$(sha256sum "$implicitDenoLock" | cut -d' ' -f1)
 
