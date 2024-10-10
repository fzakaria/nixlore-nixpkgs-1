From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] cmake: do in fact use the Darwin SDK in the setup hook
Date: Thu, 10 Oct 2024 22:37:38 +0000
Message-ID: <347814.patch.472d10b75bd4@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/472d10b75bd462bb1e94625d23f9da5f15457d24
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/setup-hook.sh | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index 0bb0426bca82..3df8b9bd986b 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -57,9 +57,6 @@ cmakeConfigurePhase() {
     # because we usually do not package the framework
     prependToVar cmakeFlags "-DCMAKE_FIND_FRAMEWORK=LAST"
 
-    # we never want to use the global macOS SDK
-    prependToVar cmakeFlags "-DCMAKE_OSX_SYSROOT="
-
     # correctly detect our clang compiler
     prependToVar cmakeFlags "-DCMAKE_POLICY_DEFAULT_CMP0025=NEW"
 
