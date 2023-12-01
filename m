From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] plasma-hud: fix potential splicing issue (see #211340)
Date: Fri, 01 Dec 2023 16:32:03 +0000
Message-ID: <271479.patch.55b7c924c496@nixpkgs.nixlore.dev>
In-Reply-To: <271479@nixpkgs.nixlore.dev>
References: <271479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271479/commits/55b7c924c49685074817ab2e5ab0b92c2cdb9b1b
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/plasma-hud/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
index ce26b5e9e3be..b0adf0e1efc6 100644
--- a/pkgs/misc/plasma-hud/default.nix
+++ b/pkgs/misc/plasma-hud/default.nix
@@ -1,12 +1,12 @@
 { wrapGAppsHook
 , lib
-, python3
+, python3Packages
 , fetchFromGitHub
 , rofi
 , gobject-introspection
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "plasma-hud";
   version = "19.10.1";
   format = "other";
@@ -23,7 +23,7 @@ python3.pkgs.buildPythonApplication rec {
     wrapGAppsHook
   ];
 
-  propagatedBuildInputs = (with python3.pkgs; [
+  propagatedBuildInputs = (with python3Packages; [
     dbus-python
     pygobject3
     setproctitle
