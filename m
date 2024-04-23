From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/71] python3Packages.torch: NCCL static library is in static output
Date: Tue, 23 Apr 2024 03:55:22 +0000
Message-ID: <306172.patch.62796e8d6118@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/62796e8d6118f28ac99fdcb88da23e1ded5ece70
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index 22fbc270a9a6..50b031e0082a 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -478,7 +478,8 @@ buildPythonPackage rec {
       ++ lists.optionals (cudaPackages ? cudnn) [ cudnn ]
       ++ lists.optionals useSystemNccl [
         # Some platforms do not support NCCL (i.e., Jetson)
-        nccl # Provides nccl.h AND a static copy of NCCL!
+        (lib.getDev nccl)
+        (lib.getOutput "static" nccl)
       ]
       ++ lists.optionals (strings.versionOlder cudaVersion "11.8") [
         cuda_nvprof # <cuda_profiler_api.h>
