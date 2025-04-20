From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pygame-ce: mark as broken on darwin
Date: Sun, 20 Apr 2025 19:47:06 +0000
Message-ID: <400379.patch.a20851f480d7@nixpkgs.nixlore.dev>
In-Reply-To: <400379@nixpkgs.nixlore.dev>
References: <400379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400379/commits/a20851f480d750678655e2dbbfb6bc2045573f85
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/400378
---
 pkgs/development/python-modules/pygame-ce/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index 3f0c7e30b98c..7ae71a8be1a3 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -162,5 +162,12 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl21Plus;
     maintainers = [ lib.maintainers.pbsds ];
     platforms = lib.platforms.unix;
+    badPlatforms = [
+      # loading pygame.tests.font_test
+      # /nix/store/mrvg4qq09d51w5s95v15y4ym05q009fd-stdenv-darwin/setup: line 1771: 64131 Segmentation fault: 11
+      #
+      # https://github.com/NixOS/nixpkgs/issues/400378
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
