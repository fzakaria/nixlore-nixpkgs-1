From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] plasma-hud: formatting
Date: Fri, 01 Dec 2023 16:32:00 +0000
Message-ID: <271479.patch.657a71634a4f@nixpkgs.nixlore.dev>
In-Reply-To: <271479@nixpkgs.nixlore.dev>
References: <271479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271479/commits/657a71634a4f04135df5527296927b45696412b9
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/plasma-hud/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
index eb5c8e568480..ed61a5821ca3 100644
--- a/pkgs/misc/plasma-hud/default.nix
+++ b/pkgs/misc/plasma-hud/default.nix
@@ -1,8 +1,15 @@
-{ wrapGAppsHook, lib, python3, fetchFromGitHub, rofi, gobject-introspection }:
-
-python3.pkgs.buildPythonApplication rec{
+{ wrapGAppsHook
+, lib
+, python3
+, fetchFromGitHub
+, rofi
+, gobject-introspection
+}:
+
+python3.pkgs.buildPythonApplication rec {
   pname = "plasma-hud";
   version = "19.10.1";
+  format = "other";
 
   src = fetchFromGitHub {
     owner = "Zren";
@@ -22,7 +29,7 @@ python3.pkgs.buildPythonApplication rec{
     setproctitle
     xlib
   ]) ++ [ rofi ];
-  format = "other";
+
   postPatch = ''
     sed -i "s:/usr/lib/plasma-hud:$out/bin:" etc/xdg/autostart/plasma-hud.desktop
   '';
