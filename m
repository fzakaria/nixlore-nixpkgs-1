From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] streamdeck-ui: fix project version
Date: Mon, 20 Nov 2023 01:42:56 +0000
Message-ID: <268616.patch.8cad82aed00b@nixpkgs.nixlore.dev>
In-Reply-To: <268616@nixpkgs.nixlore.dev>
References: <268616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268616/commits/8cad82aed00b2b66952292c7e81584209862f139
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/streamdeck-ui/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
index 873a87ca4ae6..7b2c5e979b8d 100644
--- a/pkgs/applications/misc/streamdeck-ui/default.nix
+++ b/pkgs/applications/misc/streamdeck-ui/default.nix
@@ -1,6 +1,7 @@
 { lib
 , python3Packages
 , fetchFromGitHub
+, fetchpatch
 , substituteAll
 , copyDesktopItems
 , writeText
@@ -26,6 +27,13 @@ python3Packages.buildPythonApplication rec {
     # nixpkgs has a newer pillow version
     ./update-pillow.patch
 
+    # upstream forgot to bump the project version
+    (fetchpatch {
+      name = "bump-version.patch";
+      url = "https://github.com/streamdeck-linux-gui/streamdeck-linux-gui/commit/bd76e7e3e0ac0da6dd070c3e81f4fcbed2db825a.patch";
+      sha256 = "sha256-GXz/a0fDmcPoHBHPYbjPkrhOMTJgoz0BRx+TkGi96QE=";
+    })
+
     # fix path to fc-list
     (substituteAll {
       src = ./fix-fc-list.patch;
