From: "Robin Stumm" <serverkorken@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig.hook: fix broken cache dir in impure devshells
Date: Fri, 10 May 2024 13:48:46 +0000
Message-ID: <310588.patch.44b8f61ff2e0@nixpkgs.nixlore.dev>
In-Reply-To: <310588@nixpkgs.nixlore.dev>
References: <310588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310588/commits/44b8f61ff2e08f9de7202e3e3a6d1a1ffc416597
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/setup-hook.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
index 689ebec8a307..e1c4fcb957c9 100644
--- a/pkgs/development/compilers/zig/setup-hook.sh
+++ b/pkgs/development/compilers/zig/setup-hook.sh
@@ -3,6 +3,8 @@
 readonly zigDefaultFlagsArray=(@zig_default_flags@)
 
 function zigSetGlobalCacheDir {
+    if [ "${IN_NIX_SHELL-}" = impure ]; then return 0; fi
+
     ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
     export ZIG_GLOBAL_CACHE_DIR
 }
