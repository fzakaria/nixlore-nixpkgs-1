From: "Emil Thorsoe" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparse: set llvm to llvm_14
Date: Thu, 30 Nov 2023 21:07:03 +0000
Message-ID: <271285.patch.8f64f7edbe5d@nixpkgs.nixlore.dev>
In-Reply-To: <271285@nixpkgs.nixlore.dev>
References: <271285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271285/commits/8f64f7edbe5de37ab229e4f52fc538507743107f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm_16 fails to compile
llvm_15 fails tests

(cherry picked from commit 172a5a2104aef6a915956bd8d3b54c121189c5dd)
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index becbc80491e7..cd8bcb7a5307 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20091,7 +20091,9 @@ with pkgs;
 
   snowman = qt5.callPackage ../development/tools/analysis/snowman { };
 
-  sparse = callPackage ../development/tools/analysis/sparse { };
+  sparse = callPackage ../development/tools/analysis/sparse {
+    llvm = llvm_14;
+  };
 
   speedtest-cli = with python3Packages; toPythonApplication speedtest-cli;
 
