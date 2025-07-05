From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rsync: add fakeroot to `checkInputs` on Darwin
Date: Sat, 05 Jul 2025 08:12:56 +0000
Message-ID: <422649.patch.011e29d1be4c@nixpkgs.nixlore.dev>
In-Reply-To: <422649@nixpkgs.nixlore.dev>
References: <422649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422649/commits/011e29d1be4cf5b335ef1fce1dfc3396978c46d0
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8e8f7c7fabe5 ("rsync: unblock tests on darwin") removed fakeroot from
rsync's checkInputs on Darwin. fakeroot has since been fixed on Darwin
in d4a746a608b4 ("fakeroot: add patches for Darwin"). Re-add fakeroot to
enable the currently-skipped chown and device tests.
---
 pkgs/applications/networking/sync/rsync/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index 828f25be8bfc..3f467b33c333 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -51,8 +51,7 @@ stdenv.mkDerivation rec {
   ++ lib.optional enableOpenSSL openssl
   ++ lib.optional enableXXHash xxHash;
 
-  # fakeroot doesn't work well on darwin anymore, apparently
-  checkInputs = lib.optionals (!stdenv.isDarwin) [ fakeroot ];
+  checkInputs = [ fakeroot ];
 
   configureFlags = [
     (lib.enableFeature enableLZ4 "lz4")
