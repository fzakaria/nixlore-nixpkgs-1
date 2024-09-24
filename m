From: "cfhammill" <christopher.hammill@unityhealth.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openai-triton: fix stubs path
Date: Tue, 24 Sep 2024 17:49:17 +0000
Message-ID: <344259.patch.9b0f1c2ced19@nixpkgs.nixlore.dev>
In-Reply-To: <344259@nixpkgs.nixlore.dev>
References: <344259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344259/commits/9b0f1c2ced1949ff64d45363162d5dfcfc3ba9d2
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to get flash-attn to test clean because triton
couldn't find cuda. The previous path does not exist any longer
so needed to be moved.
---
 pkgs/development/python-modules/triton/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 98585b850e91..654e131034a9 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -70,7 +70,7 @@ buildPythonPackage rec {
           new = [
             "-lcuda"
             "-L${addDriverRunpath.driverLink}"
-            "-L${cudaPackages.cuda_cudart}/lib/stubs/"
+            "-L${cudaPackages.cuda_cudart.stubs}/lib/"
           ];
         in
         {
