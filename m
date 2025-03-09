From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdk3-master: unbreak on GCC-14
Date: Sun, 09 Mar 2025 20:50:02 +0000
Message-ID: <388527.patch.5e7f1dc98c6f@nixpkgs.nixlore.dev>
In-Reply-To: <388527@nixpkgs.nixlore.dev>
References: <388527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388527/commits/5e7f1dc98c6f12784cfabf8a1e1bff63252d6bab
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdk3-master/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/md/mdk3-master/package.nix b/pkgs/by-name/md/mdk3-master/package.nix
index 2c0a9c5be10c..0dd2ebdbce60 100644
--- a/pkgs/by-name/md/mdk3-master/package.nix
+++ b/pkgs/by-name/md/mdk3-master/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation rec {
 
   runtimeDependencies = [ wirelesstools ];
 
+  # fix
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   installPhase = ''
     runHook preInstall
     make -C osdep install
