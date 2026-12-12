From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] dl-poly-classic-mpi: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:08:20 +0000
Message-ID: <601206.patch.76f2137e8c27@nixpkgs.nixlore.dev>
In-Reply-To: <601206@nixpkgs.nixlore.dev>
References: <601206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601206/commits/76f2137e8c27747f222bda0be0fb2cb4b1abffca
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dl-poly-classic-mpi/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dl/dl-poly-classic-mpi/package.nix b/pkgs/by-name/dl/dl-poly-classic-mpi/package.nix
index 3ec63f344cd5..1cd67947605c 100644
--- a/pkgs/by-name/dl/dl-poly-classic-mpi/package.nix
+++ b/pkgs/by-name/dl/dl-poly-classic-mpi/package.nix
@@ -15,7 +15,13 @@ stdenv.mkDerivation {
     sha256 = "1r76zvln3bwycxlmqday0sqzv5j260y7mdh66as2aqny6jzd5ld7";
   };
 
-  nativeBuildInputs = [ gfortran ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    gfortran
+    mpi # mpif90
+  ];
 
   buildInputs = [ mpi ];
 
