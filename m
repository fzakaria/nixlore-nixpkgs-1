From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] wrapGAppsHook: append *Phases with appendToVar
Date: Thu, 31 Oct 2024 20:41:19 +0000
Message-ID: <352709.patch.9e4756b6869d@nixpkgs.nixlore.dev>
In-Reply-To: <352709@nixpkgs.nixlore.dev>
References: <352709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352709/commits/9e4756b6869d49b5443aa1c96e9b0e810f3fb7b1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
index 0acf4a8e6f8d..b2e52f574a52 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
@@ -34,7 +34,7 @@ gappsWrapperArgsHook() {
     done
 }
 
-preFixupPhases+=" gappsWrapperArgsHook"
+appendToVar preFixupPhases gappsWrapperArgsHook
 
 wrapGApp() {
     local program="$1"
