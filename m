From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages: 16.0.6 -> 17.0.6 on Linux
Date: Wed, 31 Jan 2024 18:35:38 +0000
Message-ID: <285333.patch.f17bf25b4e44@nixpkgs.nixlore.dev>
In-Reply-To: <285333@nixpkgs.nixlore.dev>
References: <285333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285333/commits/f17bf25b4e4483e07748c26789e653e42298bf09
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc is already using LLVM 17, so as long as we don't find that
anything widely used part of a NixOS system has a hard requirement of
LLVM 16 over LLVM 17, it makes sense to upgrade the default to
minimise the number of LLVMs in closures.

All my systems build fine with LLVM 17 as the default.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9313d23f162d..cd6bc3ecdea8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16542,7 +16542,7 @@ with pkgs;
       /**/ if platform.isDarwin then 16
       else if platform.isFreeBSD then 12
       else if platform.isAndroid then 12
-      else if platform.isLinux then 16
+      else if platform.isLinux then 17
       else if platform.isWasm then 16
       # For unknown systems, assume the latest version is required.
       else 17;
