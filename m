From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] ior: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:33:00 +0000
Message-ID: <601015.patch.3117a2e00c86@nixpkgs.nixlore.dev>
In-Reply-To: <601015@nixpkgs.nixlore.dev>
References: <601015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601015/commits/3117a2e00c8668b2f0d38700c1b73d880ab4464c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ior/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/io/ior/package.nix b/pkgs/by-name/io/ior/package.nix
index 9175f4017add..3ab1e0c04428 100644
--- a/pkgs/by-name/io/ior/package.nix
+++ b/pkgs/by-name/io/ior/package.nix
@@ -30,14 +30,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    perl
     pkg-config
   ];
 
   buildInputs = [
     mpi
-    perl
   ];
 
   enableParallelBuilding = true;
