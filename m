From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smem: enable matplotlib
Date: Sun, 30 Mar 2025 15:55:15 +0000
Message-ID: <394650.patch.4494a74190d4@nixpkgs.nixlore.dev>
In-Reply-To: <394650@nixpkgs.nixlore.dev>
References: <394650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394650/commits/4494a74190d40f2872529debae2d51f6c81ef4b4
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it able to show a pie chart graph:

    smem --pie=pss

I chose this pattern for adding the python package because it seemed simplest to
me.
---
 pkgs/by-name/sm/smem/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smem/package.nix b/pkgs/by-name/sm/smem/package.nix
index 70ef87692d0c..beb89c1bda6a 100644
--- a/pkgs/by-name/sm/smem/package.nix
+++ b/pkgs/by-name/sm/smem/package.nix
@@ -14,7 +14,9 @@ stdenv.mkDerivation rec {
     sha256 = "19ibv1byxf2b68186ysrgrhy5shkc5mc69abark1h18yigp3j34m";
   };
 
-  buildInputs = [ python3 ];
+  buildInputs = [
+    (python3.withPackages (pp: [ pp.matplotlib ]))
+  ];
 
   makeFlags = [ "smemcap" ];
 
