From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glslang: fix symlink from dev to use bin
Date: Mon, 05 Aug 2024 21:55:35 +0000
Message-ID: <332581.patch.3342050260fb@nixpkgs.nixlore.dev>
In-Reply-To: <332581@nixpkgs.nixlore.dev>
References: <332581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332581/commits/3342050260fb83ad02a44dbdf49a7cc616d83fa0
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/glslang/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/glslang/default.nix b/pkgs/development/compilers/glslang/default.nix
index fff581bae4f6..9d67dde87c2d 100644
--- a/pkgs/development/compilers/glslang/default.nix
+++ b/pkgs/development/compilers/glslang/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
       --replace-fail "includedir=$dev/$dev" "includedir=$dev"
 
     # add a symlink for backwards compatibility
-    ln -s $dev/bin/glslang $dev/bin/glslangValidator
+    ln -s $bin/bin/glslang $bin/bin/glslangValidator
   '';
 
   meta = with lib; {
