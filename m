From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] build-support: update `addBinToPathHook` hook
Date: Fri, 14 Feb 2025 09:52:35 +0000
Message-ID: <381997.patch.309d875dab80@nixpkgs.nixlore.dev>
In-Reply-To: <381997@nixpkgs.nixlore.dev>
References: <381997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381997/commits/309d875dab80917b8fb97dce44614234f7f626ae
X-GitHub-Login: Djabx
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
