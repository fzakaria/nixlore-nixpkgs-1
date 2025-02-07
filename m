From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] build-support: update `addBinToPathHook` hook
Date: Fri, 07 Feb 2025 12:27:58 +0000
Message-ID: <380071.patch.309d875dab80@nixpkgs.nixlore.dev>
In-Reply-To: <380071@nixpkgs.nixlore.dev>
References: <380071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380071/commits/309d875dab80917b8fb97dce44614234f7f626ae
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62d4ca6101ac9644331c4d7edfb408569c6ed86a)
---
 pkgs/build-support/setup-hooks/add-bin-to-path.sh | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/add-bin-to-path.sh b/pkgs/build-support/setup-hooks/add-bin-to-path.sh
index 308c2706fd05..375a544dc6a4 100644
--- a/pkgs/build-support/setup-hooks/add-bin-to-path.sh
+++ b/pkgs/build-support/setup-hooks/add-bin-to-path.sh
@@ -5,10 +5,8 @@ export PATH
 
 addBinToPath () {
     # shellcheck disable=SC2154
-    if [ -d "$out/bin" ]; then
-        PATH="$out/bin:$PATH"
-        export PATH
-    fi
+    PATH="$out/bin:$PATH"
+    export PATH
 }
 
 # shellcheck disable=SC2154
