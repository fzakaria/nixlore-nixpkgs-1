From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] foundationdb: clean up 'with' syntax
Date: Mon, 03 Feb 2025 12:45:06 +0000
Message-ID: <379091.patch.2a51dde76b13@nixpkgs.nixlore.dev>
In-Reply-To: <379091@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091/commits/2a51dde76b130bc61f7494012b4fbec46af3db43
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
Co-authored-by: Jonas Heinrich <onny@project-insanity.org>
---
 pkgs/servers/foundationdb/cmake.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
index 48e41ce1b5d1..dbfe3bf51248 100644
--- a/pkgs/servers/foundationdb/cmake.nix
+++ b/pkgs/servers/foundationdb/cmake.nix
@@ -162,14 +162,14 @@ let
         "pythonsrc"
       ];
 
-      meta = with lib; {
+      meta = {
         description = "Open source, distributed, transactional key-value store";
         homepage = "https://www.foundationdb.org";
-        license = licenses.asl20;
-        platforms = [ "x86_64-linux" ] ++ lib.optionals (!(avxEnabled version)) [ "aarch64-linux" ];
+        lib.license = lib.licenses.asl20;
+        lib.platforms = [ "x86_64-linux" ] ++ lib.optionals (!(avxEnabled version)) [ "aarch64-linux" ];
         # Fails when cross-compiling with "/bin/sh: gcc-ar: not found"
         broken = stdenv.buildPlatform != stdenv.hostPlatform;
-        maintainers = with maintainers; [
+        maintainers = with lib.maintainers; [
           thoughtpolice
           lostnet
         ];
