From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mamba-cpp: 2.0.5 -> 2.1.0
Date: Sun, 06 Apr 2025 14:31:44 +0000
Message-ID: <396567.patch.59b3409db3aa@nixpkgs.nixlore.dev>
In-Reply-To: <396567@nixpkgs.nixlore.dev>
References: <396567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396567/commits/59b3409db3aad1f00cbfbf23117746621cbc924e
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mamba-cpp/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mamba-cpp/package.nix b/pkgs/by-name/ma/mamba-cpp/package.nix
index 3d501df085ed..f541eb67dd4b 100644
--- a/pkgs/by-name/ma/mamba-cpp/package.nix
+++ b/pkgs/by-name/ma/mamba-cpp/package.nix
@@ -13,16 +13,17 @@
   tl-expected,
   libmamba,
   python3,
+  versionCheckHook,
 }:
 stdenv.mkDerivation rec {
   pname = "mamba-cpp";
-  version = "2.0.5";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "mamba-org";
     repo = "mamba";
-    rev = "micromamba-${version}";
-    hash = "sha256-o5shAmsplJS2WZ4HhAt1U27KqUheVxZTkjlyxR7EYxI=";
+    tag = version;
+    hash = "sha256-7YR3ToPz80I9d1pRNiEaoIacVyaz2mqzdm0h5WGSb2g=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -46,6 +47,8 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "BUILD_LIBMAMBA" false)
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = with lib; {
     description = "Reimplementation of the conda package manager";
     homepage = "https://github.com/mamba-org/mamba";
