From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.extra-cmake-modules: stop propagating userEnvPkgs
Date: Fri, 13 Jun 2025 15:27:21 +0000
Message-ID: <416479.patch.f7307e791223@nixpkgs.nixlore.dev>
In-Reply-To: <416479@nixpkgs.nixlore.dev>
References: <416479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416479/commits/f7307e791223c447985c903e66dd65e656a8d0a0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is stupid. We should not be doing this. I'm sure we're about
to find that it's somehow load bearing.
---
 pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
index 85ba59faf8df..d62f70ae7663 100644
--- a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
+++ b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
@@ -104,10 +104,5 @@ ecmHostPathHook() {
             break
         fi
     done
-
-    if [ -d "$1/share/dbus-1" ]
-    then
-        appendToVar propagatedUserEnvPkgs "$1"
-    fi
 }
 addEnvHooks "$hostOffset" ecmHostPathHook
