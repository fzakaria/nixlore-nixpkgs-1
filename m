From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cudaPackages.cudnn: replace use of `getExe'` by `getExe`
Date: Sat, 03 Aug 2024 08:17:27 +0000
Message-ID: <331942.patch.3772ad92a310@nixpkgs.nixlore.dev>
In-Reply-To: <331942@nixpkgs.nixlore.dev>
References: <331942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331942/commits/3772ad92a310298c362f3094ec2b575119eb8a6a
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cudnn/fixup.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/cudnn/fixup.nix b/pkgs/development/cuda-modules/cudnn/fixup.nix
index 054bb17e6830..183f38cfd4cf 100644
--- a/pkgs/development/cuda-modules/cudnn/fixup.nix
+++ b/pkgs/development/cuda-modules/cudnn/fixup.nix
@@ -48,8 +48,8 @@ finalAttrs: prevAttrs: {
         && strings.versionOlder finalAttrs.version "9.0.0.0"
       )
       ''
-        ${meta.getExe' patchelf "patchelf"} $lib/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
-        ${meta.getExe' patchelf "patchelf"} $lib/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
+        ${meta.getExe patchelf} $lib/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
+        ${meta.getExe patchelf} $lib/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
       '';
 
   passthru.useCudatoolkitRunfile = strings.versionOlder cudaVersion "11.3.999";
