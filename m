From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] costa: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:08:19 +0000
Message-ID: <601206.patch.ed8211a037cc@nixpkgs.nixlore.dev>
In-Reply-To: <601206@nixpkgs.nixlore.dev>
References: <601206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601206/commits/ed8211a037cc069db233c2a7cf7ff00fc498ad30
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/costa/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/costa/package.nix b/pkgs/by-name/co/costa/package.nix
index e43a146cfe47..fcbc4d31a7b7 100644
--- a/pkgs/by-name/co/costa/package.nix
+++ b/pkgs/by-name/co/costa/package.nix
@@ -19,7 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6U0L5Bthcspv0McMEUWvb68+W+/oaAx2wvE5lVgqlKQ=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    mpi # MPI compiler wrappers for FindMPI
+  ];
 
   buildInputs = [ scalapack ] ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
 
