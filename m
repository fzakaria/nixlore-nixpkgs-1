From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: refactor to fix maintainers of emacs-macport
Date: Sat, 12 Oct 2024 18:15:09 +0000
Message-ID: <348124.patch.9bb4fa901d1d@nixpkgs.nixlore.dev>
In-Reply-To: <348124@nixpkgs.nixlore.dev>
References: <348124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348124/commits/9bb4fa901d1d9daefaa6248eb976dbc709a54b6d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/sources.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index ae93a2ed019a..2ad51433e215 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -50,14 +50,16 @@ let
         "macport" = "https://bitbucket.org/mituharu/emacs-mac/raw/${rev}/NEWS-mac";
       }.${variant};
       license = lib.licenses.gpl3Plus;
-      maintainers = with lib.maintainers; [
-        AndersonTorres
-        adisbladis
-        jwiegley
-        lovek323
-        matthewbauer
-        # atemu for issues relating to Macport
-      ];
+      maintainers = {
+        "mainline" = with lib.maintainers; [
+          AndersonTorres
+          adisbladis
+          jwiegley
+          lovek323
+          matthewbauer
+        ];
+        "macport" = with lib.maintainers; [ ];
+      }.${variant};
       platforms = {
         "mainline" = lib.platforms.all;
         "macport" = lib.platforms.darwin;
