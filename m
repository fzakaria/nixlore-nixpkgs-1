From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] lumafly: use nix-update-script
Date: Thu, 13 Mar 2025 03:19:27 +0000
Message-ID: <389421.patch.20bbcae7afbb@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/20bbcae7afbb9d23154140d52f701bc63fe0d7f5
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lumafly/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/lu/lumafly/package.nix b/pkgs/by-name/lu/lumafly/package.nix
index 397b0e1b820a..1f36430c1997 100644
--- a/pkgs/by-name/lu/lumafly/package.nix
+++ b/pkgs/by-name/lu/lumafly/package.nix
@@ -9,7 +9,7 @@
   icoutils,
   copyDesktopItems,
   makeDesktopItem,
-  writeScript,
+  nix-update-script,
 }:
 buildDotnetModule rec {
   pname = "lumafly";
@@ -34,16 +34,7 @@ buildDotnetModule rec {
 
   selfContainedBuild = true;
 
-  passthru.updateScript = writeScript "update-lumafly" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell --pure -i bash -p bash nix nix-update git cacert
-    set -eo pipefail
-
-    prev_version=$(nix eval --raw -f. lumafly.version)
-    nix-update lumafly
-    [[ $(nix eval --raw -f. lumafly.version) == "$prev_version" ]] ||
-      $(nix-build . -A lumafly.fetch-deps --no-out-link)
-  '';
+  passthru.updateScript = nix-update-script { };
 
   runtimeDeps = [
     zlib
