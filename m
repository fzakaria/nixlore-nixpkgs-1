From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/38] cudaPackages.setupCudaHook: source only from nativeBuildInputs
Date: Fri, 08 Dec 2023 23:52:48 +0000
Message-ID: <273040.patch.a557b5004aa3@nixpkgs.nixlore.dev>
In-Reply-To: <273040@nixpkgs.nixlore.dev>
References: <273040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273040/commits/a557b5004aa3360807ef2e5fd1ae3854a10ca8be
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37ec2cb6b173c7d5b78ec704db533454f9bc84ba)
---
 .../development/compilers/cudatoolkit/hooks/setup-cuda-hook.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/cudatoolkit/hooks/setup-cuda-hook.sh b/pkgs/development/compilers/cudatoolkit/hooks/setup-cuda-hook.sh
index 0272e7938b9a..0fa8883081c5 100644
--- a/pkgs/development/compilers/cudatoolkit/hooks/setup-cuda-hook.sh
+++ b/pkgs/development/compilers/cudatoolkit/hooks/setup-cuda-hook.sh
@@ -1,5 +1,8 @@
 # shellcheck shell=bash
 
+# Only run the hook from nativeBuildInputs
+(( "$hostOffset" == -1 && "$targetOffset" == 0)) || return 0
+
 echo Sourcing setup-cuda-hook >&2
 
 extendCUDAToolkit_ROOT() {
