From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] hp2p: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:32:59 +0000
Message-ID: <601015.patch.814dc04a2590@nixpkgs.nixlore.dev>
In-Reply-To: <601015@nixpkgs.nixlore.dev>
References: <601015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601015/commits/814dc04a25906246eb20a40311b2248f88305ba6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hp2p/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hp/hp2p/package.nix b/pkgs/by-name/hp/hp2p/package.nix
index 62d5179b8828..e1985c056524 100644
--- a/pkgs/by-name/hp/hp2p/package.nix
+++ b/pkgs/by-name/hp/hp2p/package.nix
@@ -21,9 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   enableParallelBuilding = true;
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     autoconf
     automake
+    mpi # mpicc and mpic++
     python3Packages.wrapPython
   ];
   buildInputs = [
