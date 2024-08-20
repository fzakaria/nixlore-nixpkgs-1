From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] aws-c-common: fix setup hook cmakeFlags for __structuredAttrs
Date: Tue, 20 Aug 2024 22:07:54 +0000
Message-ID: <336178.patch.8fa3649f99a3@nixpkgs.nixlore.dev>
In-Reply-To: <336178@nixpkgs.nixlore.dev>
References: <336178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336178/commits/8fa3649f99a3438d9236020fe761d22eae893d51
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aws-c-common/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/aws-c-common/setup-hook.sh b/pkgs/development/libraries/aws-c-common/setup-hook.sh
index e670f7cf8529..174933621f00 100644
--- a/pkgs/development/libraries/aws-c-common/setup-hook.sh
+++ b/pkgs/development/libraries/aws-c-common/setup-hook.sh
@@ -1,5 +1,5 @@
 addAwsCCommonModuleDir() {
-    cmakeFlags="-DCMAKE_MODULE_PATH=@out@/lib/cmake ${cmakeFlags:-}"
+    prependToVar cmakeFlags "-DCMAKE_MODULE_PATH=@out@/lib/cmake"
 }
 
 postHooks+=(addAwsCCommonModuleDir)
