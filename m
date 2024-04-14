From: "J. L. Bowden" <J.L.Bowden@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradience: add python3Packages.packaging to propagatedBuildInputs
Date: Sun, 14 Apr 2024 14:27:45 +0000
Message-ID: <304041.patch.e17aeff80705@nixpkgs.nixlore.dev>
In-Reply-To: <304041@nixpkgs.nixlore.dev>
References: <304041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304041/commits/e17aeff80705a318b7dd1f14c2dcc50cd8fde498
X-GitHub-Login: RoseHobgoblin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For whatever reason, Gradience was failing to start up and demanding packaging.

This patch adds packaging and allows Gradience to start up.
---
 pkgs/applications/misc/gradience/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/gradience/default.nix b/pkgs/applications/misc/gradience/default.nix
index fcb7d10c0162..3ddbe86cd78b 100644
--- a/pkgs/applications/misc/gradience/default.nix
+++ b/pkgs/applications/misc/gradience/default.nix
@@ -67,6 +67,7 @@ python3Packages.buildPythonApplication rec {
     pygobject3
     svglib
     yapsy
+    packaging
   ];
 
   preFixup = ''
