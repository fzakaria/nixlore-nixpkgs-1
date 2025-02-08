From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minc_tools: fix build
Date: Sat, 08 Feb 2025 15:57:35 +0000
Message-ID: <380393.patch.81677e696e9f@nixpkgs.nixlore.dev>
In-Reply-To: <380393@nixpkgs.nixlore.dev>
References: <380393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380393/commits/81677e696e9fdf7cd21939c430abe61805c233a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/minc-tools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/science/biology/minc-tools/default.nix b/pkgs/applications/science/biology/minc-tools/default.nix
index d4b98fce8719..8cd3cf2b81ad 100644
--- a/pkgs/applications/science/biology/minc-tools/default.nix
+++ b/pkgs/applications/science/biology/minc-tools/default.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation rec {
     "-DNIFTI_INCLUDE_DIR=${nifticlib}/include/nifti"
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-D_FillValue=NC_FillValue";
+
   postFixup = ''
     for prog in minccomplete minchistory mincpik; do
       wrapProgram $out/bin/$prog --prefix PERL5LIB : $PERL5LIB
@@ -62,5 +64,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ bcdarwin ];
     platforms = platforms.unix;
     license = licenses.free;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
