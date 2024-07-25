From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepmenu: 1.4.0 -> 1.4.2
Date: Thu, 25 Jul 2024 20:20:29 +0000
Message-ID: <328672.c2251328094@nixpkgs.nixlore.dev>
In-Reply-To: <328672@nixpkgs.nixlore.dev>
References: <328672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328672#issuecomment-2251328094
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause for this issue is that it expects `xsel` or `xclip` in PATH to run one of its tests. Adding `xsel` to `nativeCheckInputs` fixes it for me!

```diff
diff --git a/pkgs/applications/misc/keepmenu/default.nix b/pkgs/applications/misc/keepmenu/default.nix
index 076c9b55dc79..dab893d45f0c 100644
--- a/pkgs/applications/misc/keepmenu/default.nix
+++ b/pkgs/applications/misc/keepmenu/default.nix
@@ -1,4 +1,4 @@
-{ lib, python3Packages, fetchFromGitHub, xvfb-run, xdotool, dmenu }:
+{ lib, python3Packages, fetchFromGitHub, xvfb-run, xdotool, xsel, dmenu }:
 
 python3Packages.buildPythonApplication rec {
   pname = "keepmenu";
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication rec {
     pynput
   ];
 
-  nativeCheckInputs = [ xvfb-run xdotool dmenu ];
+  nativeCheckInputs = [ xvfb-run xdotool xsel dmenu ];
 
   postPatch = ''
     substituteInPlace tests/keepmenu-config.ini tests/tests.py \

```
