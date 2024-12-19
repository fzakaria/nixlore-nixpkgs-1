From: "GGG" <gggkiller2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wrapGAppsHook: fix issues with `set -u`
Date: Thu, 19 Dec 2024 14:14:50 +0000
Message-ID: <366553.patch.5999408249a8@nixpkgs.nixlore.dev>
In-Reply-To: <366553@nixpkgs.nixlore.dev>
References: <366553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366553/commits/5999408249a83ea788c89137e7b824b53b670951
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
index b2e52f574a52..7487dabd5aad 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
@@ -28,7 +28,7 @@ gappsWrapperArgsHook() {
     fi
 
     for v in ${wrapPrefixVariables:-} GST_PLUGIN_SYSTEM_PATH_1_0 GI_TYPELIB_PATH GRL_PLUGIN_PATH; do
-        if [ -n "${!v}" ]; then
+        if [ -n "${!v:-}" ]; then
             gappsWrapperArgs+=(--prefix "$v" : "${!v}")
         fi
     done
