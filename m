From: "Robbie Buxton" <robbiesbuxton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fixed bug where required cuda packages could only be toggled through config.cudaSupport
Date: Fri, 01 Mar 2024 18:34:06 +0000
Message-ID: <292629.patch.fc8b6762ddcd@nixpkgs.nixlore.dev>
In-Reply-To: <292629@nixpkgs.nixlore.dev>
References: <292629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292629/commits/fc8b6762ddcdce20ee918862dc0d3a12dee8ba03
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Robbie Buxton <robbiesbuxton@gmail.com>
---
 pkgs/development/libraries/dlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
index 50709cae8c0b..e433ec46a302 100644
--- a/pkgs/development/libraries/dlib/default.nix
+++ b/pkgs/development/libraries/dlib/default.nix
@@ -54,7 +54,7 @@
     lapack
   ]
   ++ lib.optionals guiSupport [ libX11 ]
-  ++ lib.optionals config.cudaSupport (with cudaPackages; [
+  ++ lib.optionals cudaSupport (with cudaPackages; [
     cuda_cudart.dev
     cuda_cudart.lib
     cuda_cudart.static
