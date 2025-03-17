From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: fix eval on Nix 2.3
Date: Mon, 17 Mar 2025 19:46:26 +0000
Message-ID: <390740.patch.4d1a26b2ad34@nixpkgs.nixlore.dev>
In-Reply-To: <390740@nixpkgs.nixlore.dev>
References: <390740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390740/commits/4d1a26b2ad34b3ae7f812c65978c24cd48506222
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index c81d2762d5f4..d434e29bc4ab 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -7,7 +7,7 @@ let
   mkGodotPackages =
     versionPrefix:
     let
-      attrs = import ./${versionPrefix};
+      attrs = import (./. + "/${versionPrefix}/default.nix");
       inherit (attrs)
         version
         hash
