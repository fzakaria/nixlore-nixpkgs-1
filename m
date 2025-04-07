From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] android-studio: take ownership as NixOS/android
Date: Mon, 07 Apr 2025 17:40:38 +0000
Message-ID: <396869.patch.60b879b0e475@nixpkgs.nixlore.dev>
In-Reply-To: <396869@nixpkgs.nixlore.dev>
References: <396869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396869/commits/60b879b0e47591996354e29ce664c571e69cfe57
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/applications/editors/android-studio/common.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 5ac252ff941b..b613f3a06964 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -323,13 +323,12 @@ let
           # source-code itself).
           platforms = [ "x86_64-linux" ];
           maintainers =
-            with lib.maintainers;
             rec {
-              stable = [
-                alapshin
-                johnrtitor
-                numinit
-              ];
+              stable =
+                lib.teams.android.members
+                ++ (with lib.maintainers; [
+                  alapshin
+                ]);
               beta = stable;
               canary = stable;
               dev = stable;
