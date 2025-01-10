From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] qt5.wrapQtAppsHook: append *Phases with appendToVar
Date: Fri, 10 Jan 2025 15:45:57 +0000
Message-ID: <372688.patch.71444745eec5@nixpkgs.nixlore.dev>
In-Reply-To: <372688@nixpkgs.nixlore.dev>
References: <372688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372688/commits/71444745eec52fdc6075279171459ef70ba53726
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e7009dee38ccf8d188e5bbcc69df4fd656d5821)
---
 pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
index 94df0a1a8e66..413368268aa2 100644
--- a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
@@ -65,7 +65,7 @@ qtOwnPathsHook() {
     qtHostPathHook "${!outputBin}"
 }
 
-preFixupPhases+=" qtOwnPathsHook"
+appendToVar preFixupPhases qtOwnPathsHook
 
 # Note: $qtWrapperArgs still gets defined even if ${dontWrapQtApps-} is set.
 wrapQtAppsHook() {
