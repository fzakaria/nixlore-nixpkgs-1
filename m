From: "ralismark" <13449732+ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wrapGAppsHook: set GIO_EXTRA_MODULES variable
Date: Sat, 09 Mar 2024 03:33:55 +0000
Message-ID: <294411.patch.f63309a1805b@nixpkgs.nixlore.dev>
In-Reply-To: <294411@nixpkgs.nixlore.dev>
References: <294411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294411/commits/f63309a1805bd8d7d26a05121a404fa782e29cb1
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
index 0acf4a8e6f8d..e55d1055b934 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
@@ -4,6 +4,7 @@ gappsWrapperArgs=()
 find_gio_modules() {
     if [ -d "$1/lib/gio/modules" ] && [ -n "$(ls -A "$1/lib/gio/modules")" ] ; then
         gappsWrapperArgs+=(--prefix GIO_EXTRA_MODULES : "$1/lib/gio/modules")
+        addToSearchPath GIO_EXTRA_MODULES "$1/lib/gio/modules" # for nix develop shells
     fi
 }
 
