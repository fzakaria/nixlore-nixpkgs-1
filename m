From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] meson: remove unused crossMesonFlags from setup hook
Date: Sun, 09 Jun 2024 19:53:29 +0000
Message-ID: <318614.patch.7c732de6e3b3@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614/commits/7c732de6e3b35497f14a70888fe48b492f0f3cac
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was used in ##35666 to add the --cross-file argument, but #86080
moved that somewhere else - leaving crossMesonFlags unused.
---
 pkgs/by-name/me/meson/setup-hook.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
index 0757d06e889d..55ea8b5c1d97 100644
--- a/pkgs/by-name/me/meson/setup-hook.sh
+++ b/pkgs/by-name/me/meson/setup-hook.sh
@@ -21,7 +21,6 @@ mesonConfigurePhase() {
         "--localedir=${!outputLib}/share/locale"
         "-Dauto_features=${mesonAutoFeatures:-enabled}"
         "-Dwrap_mode=${mesonWrapMode:-nodownload}"
-        ${crossMesonFlags}
         "--buildtype=${mesonBuildType:-plain}"
     )
 
