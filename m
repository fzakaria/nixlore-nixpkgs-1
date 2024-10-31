From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] qt5.wrapQtAppsHook: append *Phases with appendToVar
Date: Thu, 31 Oct 2024 20:41:22 +0000
Message-ID: <352709.patch.3e7009dee38c@nixpkgs.nixlore.dev>
In-Reply-To: <352709@nixpkgs.nixlore.dev>
References: <352709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352709/commits/3e7009dee38ccf8d188e5bbcc69df4fd656d5821
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
