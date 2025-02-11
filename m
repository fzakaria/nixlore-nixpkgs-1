From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/lomiri: Add weather app
Date: Tue, 11 Feb 2025 22:43:51 +0000
Message-ID: <381300.patch.d4a640ba8cbe@nixpkgs.nixlore.dev>
In-Reply-To: <381300@nixpkgs.nixlore.dev>
References: <381300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381300/commits/d4a640ba8cbef51be001c7da124897d963b342d3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/lomiri.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index a05923fd82b5..77b49a03586a 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -99,8 +99,9 @@ in
             libayatana-common
             ubports-click
           ])
-          # Qt5 qtwebengine is not secure: https://github.com/NixOS/nixpkgs/pull/435067
           ++ (with pkgs.lomiri-qt6; [
+            # Qt5 qtwebengine is not secure: https://github.com/NixOS/nixpkgs/pull/435067
+            lomiri-weather-app
             morph-browser
           ])
           ++ (with pkgs.lomiri; [
