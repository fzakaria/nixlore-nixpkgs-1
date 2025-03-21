From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/display-managers: don't force graphical-session.target activation for UWSM sessions
Date: Fri, 21 Mar 2025 10:19:23 +0000
Message-ID: <391801.patch.90f4420dd282@nixpkgs.nixlore.dev>
In-Reply-To: <391801@nixpkgs.nixlore.dev>
References: <391801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391801/commits/90f4420dd28209409d01e3a594215681dfa0c2dc
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/x11/display-managers/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 7b8c8a661c95..415b50dcba23 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -33,9 +33,11 @@ let
   # xdg-autostart-generator work on sessions that are wrong, but this broke sessions
   # that do things right. So, preserve this behavior (with some extra steps) by matching
   # on XDG_CURRENT_DESKTOP and deliberately ignoring sessions we know can do the right thing.
+  # We also need to ignore sessions handled by UWSM, as those already do the right thing.
   fakeSession = action: ''
       session_is_systemd_aware=$(
         IFS=:
+        [ -n "$UWSM_FINALIZE_VARNAMES" ] && (echo "1"; exit)
         for i in $XDG_CURRENT_DESKTOP; do
           case $i in
             KDE|GNOME|Pantheon|X-NIXOS-SYSTEMD-AWARE) echo "1"; exit; ;;
