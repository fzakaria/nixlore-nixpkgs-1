From: "Nicola Squartini" <tensor5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitbox: add comment explaining the need of Qt 5
Date: Fri, 14 Mar 2025 20:09:50 +0000
Message-ID: <389926.patch.0bbeedc62cb8@nixpkgs.nixlore.dev>
In-Reply-To: <389926@nixpkgs.nixlore.dev>
References: <389926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389926/commits/0bbeedc62cb8349a1cc06b6addc4220eaa48741f
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitbox/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
index 486137a37c82..95924f254bbb 100644
--- a/pkgs/by-name/bi/bitbox/package.nix
+++ b/pkgs/by-name/bi/bitbox/package.nix
@@ -11,6 +11,8 @@
 }:
 
 let
+  # Qt 6 doesn’t provide the rcc binary so we create an ad hoc package pulling
+  # it from Qt 5.
   rcc = runCommand "rcc" { } ''
     mkdir -p $out/bin
     cp ${lib.getExe' libsForQt5.qt5.qtbase.dev "rcc"} $out/bin
