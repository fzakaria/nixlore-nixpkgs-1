From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aalib: cleanup, config.{sub,guess} updated by stdenv hook now
Date: Fri, 10 Jan 2025 16:32:07 +0000
Message-ID: <372700.patch.1c29d68344a8@nixpkgs.nixlore.dev>
In-Reply-To: <372700@nixpkgs.nixlore.dev>
References: <372700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372700/commits/1c29d68344a8365367f9f01aa29af4641f89a2eb
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/if/iftop/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/if/iftop/package.nix b/pkgs/by-name/if/iftop/package.nix
index ea33e56f5b35..2ba0eeef875f 100644
--- a/pkgs/by-name/if/iftop/package.nix
+++ b/pkgs/by-name/if/iftop/package.nix
@@ -4,7 +4,6 @@
   fetchurl,
   ncurses,
   libpcap,
-  automake,
   nixosTests,
 }:
 
@@ -21,10 +20,6 @@ stdenv.mkDerivation rec {
   # "libgcc_s.so.1 must be installed for pthread_cancel to work".
   LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-lgcc_s";
 
-  preConfigure = ''
-    cp ${automake}/share/automake*/config.{sub,guess} config
-  '';
-
   buildInputs = [
     ncurses
     libpcap
