From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] graalvmPackages.graalvm-oracle: use stdenv.hostPlatform.system
Date: Mon, 07 Jul 2025 03:25:17 +0000
Message-ID: <423088.patch.65fb3f12aabc@nixpkgs.nixlore.dev>
In-Reply-To: <423088@nixpkgs.nixlore.dev>
References: <423088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423088/commits/65fb3f12aabc9dcc606924272136a2b2a8102ce4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/graalvm-oracle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
index d700c8cb78e5..150b8a2c0267 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
@@ -9,7 +9,7 @@
 
 graalvmPackages.buildGraalvm {
   inherit useMusl version;
-  src = fetchurl (import ./hashes.nix).${version}.${stdenv.system};
+  src = fetchurl (import ./hashes.nix).${version}.${stdenv.hostPlatform.system};
   meta.platforms = builtins.attrNames (import ./hashes.nix).${version};
   meta.license = lib.licenses.unfree;
   pname = "graalvm-oracle";
