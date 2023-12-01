From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] plasma-hud: fix scoping for `propagatedBuildInputs`
Date: Fri, 01 Dec 2023 16:31:59 +0000
Message-ID: <271479.patch.aa83449e9df1@nixpkgs.nixlore.dev>
In-Reply-To: <271479@nixpkgs.nixlore.dev>
References: <271479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271479/commits/aa83449e9df1b0dbf4e03d4a84bc61c3ec463c29
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/plasma-hud/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
index 406133b21c61..eb5c8e568480 100644
--- a/pkgs/misc/plasma-hud/default.nix
+++ b/pkgs/misc/plasma-hud/default.nix
@@ -16,13 +16,12 @@ python3.pkgs.buildPythonApplication rec{
     wrapGAppsHook
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
-    rofi
+  propagatedBuildInputs = (with python3.pkgs; [
     dbus-python
     pygobject3
     setproctitle
     xlib
-  ];
+  ]) ++ [ rofi ];
   format = "other";
   postPatch = ''
     sed -i "s:/usr/lib/plasma-hud:$out/bin:" etc/xdg/autostart/plasma-hud.desktop
