From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] curlMinimal: allow local networking on Darwin
Date: Sun, 23 Feb 2025 15:58:45 +0000
Message-ID: <384543.patch.d39cb7e6cc30@nixpkgs.nixlore.dev>
In-Reply-To: <384543@nixpkgs.nixlore.dev>
References: <384543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384543/commits/d39cb7e6cc305dd9692edd88f32439e1e37f284f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes tests pass on 8.12.0

Co-authored-by: Martin Weinelt <hexa@darmstadt.ccc.de>
(cherry picked from commit bb92d2bed29a6b759af02aab3fc3303cecbe93bd)
---
 pkgs/by-name/cu/curlMinimal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 88131a86ad16..73b756e36288 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -177,6 +177,8 @@ stdenv.mkDerivation (finalAttrs: {
     rm tests/data/test1592
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   postInstall = ''
     moveToOutput bin/curl-config "$dev"
 
