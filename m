From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmix: fix cross build
Date: Tue, 07 Jan 2025 13:29:18 +0000
Message-ID: <371804.patch.7ed65d3322bc@nixpkgs.nixlore.dev>
In-Reply-To: <371804@nixpkgs.nixlore.dev>
References: <371804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371804/commits/7ed65d3322bcaaeab3d94bf2c027f0bb49399b81
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pm/pmix/package.nix b/pkgs/by-name/pm/pmix/package.nix
index f461a954906a..fc2b568ed34a 100644
--- a/pkgs/by-name/pm/pmix/package.nix
+++ b/pkgs/by-name/pm/pmix/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
       # Pin the compiler to the current version in a cross compiler friendly way.
       # Same pattern as for openmpi (see https://github.com/NixOS/nixpkgs/pull/58964#discussion_r275059427).
       substituteInPlace "''${!outputDev}"/share/pmix/pmixcc-wrapper-data.txt \
-        --replace-fail compiler=gcc \
+        --replace-fail compiler=${stdenv.cc.targetPrefix}gcc \
           compiler=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc
     '';
 
