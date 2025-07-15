From: "Ahmed Ashraf" <71288979+pxlman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] xfox: replace deprecated --replace with --replace-fail
Date: Tue, 15 Jul 2025 18:28:14 +0000
Message-ID: <425528.patch.86d0944c6108@nixpkgs.nixlore.dev>
In-Reply-To: <425528@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528/commits/86d0944c610871b40f137703096450573b5b976d
X-GitHub-Login: pxlman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: langsjo <104687438+langsjo@users.noreply.github.com>
---
 pkgs/by-name/xf/xfox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
index fff616156a06..45da1bc025a4 100644
--- a/pkgs/by-name/xf/xfox/package.nix
+++ b/pkgs/by-name/xf/xfox/package.nix
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
     python3Packages.setuptools
   ];
   postPatch = ''
-    substituteInPlace setup.py --replace "evdev-binary" "evdev"
+    substituteInPlace setup.py --replace-fail "evdev-binary" "evdev"
   '';
   meta = {
     description = "Tool to remap gamepads to act as a virtual xbox gamepad.";
