From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opensubdiv: move python3 to nativeBuildInputs
Date: Tue, 20 Feb 2024 02:45:52 +0000
Message-ID: <290096.patch.54fe2e105073@nixpkgs.nixlore.dev>
In-Reply-To: <290096@nixpkgs.nixlore.dev>
References: <290096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290096/commits/54fe2e105073bd85d7271bd179f3d09ebaf7ce1d
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opensubdiv requires the python interpreter in order to generate a few things, but no python libraries so this can be a native dependency

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/op/opensubdiv/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
index d35b64188d2c..f44e4420313f 100644
--- a/pkgs/by-name/op/opensubdiv/package.nix
+++ b/pkgs/by-name/op/opensubdiv/package.nix
@@ -38,15 +38,13 @@ stdenv.mkDerivation rec {
     [
       cmake
       pkg-config
+      python3
     ]
     ++ lib.optional cudaSupport [
       cudaPackages.cuda_nvcc
     ];
   buildInputs =
-    [
-      python3
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isUnix [
+    lib.optionals stdenv.hostPlatform.isUnix [
       libGLU
       libGL
       # FIXME: these are not actually needed, but the configure script wants them.
