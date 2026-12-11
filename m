From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libcircle: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:17:46 +0000
Message-ID: <601000.patch.425cd2f11de3@nixpkgs.nixlore.dev>
In-Reply-To: <601000@nixpkgs.nixlore.dev>
References: <601000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601000/commits/425cd2f11de3ed95bec72bcb07f604855a073604
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcircle/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libcircle/package.nix b/pkgs/by-name/li/libcircle/package.nix
index b6291c45b070..dcdb11cc2bb3 100644
--- a/pkgs/by-name/li/libcircle/package.nix
+++ b/pkgs/by-name/li/libcircle/package.nix
@@ -23,8 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    mpi # For mpicc
     pkg-config
   ];
 
