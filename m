From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libaom: fix building with llvm
Date: Thu, 16 Jan 2025 06:51:04 +0000
Message-ID: <374237.patch.98844ab4347e@nixpkgs.nixlore.dev>
In-Reply-To: <374237@nixpkgs.nixlore.dev>
References: <374237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374237/commits/98844ab4347edd7ff878224fe5279548df77065b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libaom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
index 1c1a321f2506..d21c177d3f28 100644
--- a/pkgs/by-name/li/libaom/package.nix
+++ b/pkgs/by-name/li/libaom/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
       "-DCONFIG_TUNE_VMAF=1"
     ]
     ++ lib.optionals (isCross && !stdenv.hostPlatform.isx86) [
-      "-DCMAKE_ASM_COMPILER=${stdenv.cc.targetPrefix}as"
+      "-DCMAKE_ASM_COMPILER=${lib.getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
     ]
     ++ lib.optionals stdenv.hostPlatform.isAarch32 [
       # armv7l-hf-multiplatform does not support NEON
