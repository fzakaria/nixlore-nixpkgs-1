From: "Ben Kaylor" <41012641+KaylorBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Delete pkgs/games/fflogs directory
Date: Sun, 03 Mar 2024 04:01:50 +0000
Message-ID: <292946.patch.5dba492d1fea@nixpkgs.nixlore.dev>
In-Reply-To: <292946@nixpkgs.nixlore.dev>
References: <292946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292946/commits/5dba492d1fea11dee5640f6c145495216511c451
X-GitHub-Login: KaylorBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fflogs/default.nix | 18 ------------------
 1 file changed, 18 deletions(-)
 delete mode 100644 pkgs/games/fflogs/default.nix

diff --git a/pkgs/games/fflogs/default.nix b/pkgs/games/fflogs/default.nix
deleted file mode 100644
index a80e3f3f2c5d..000000000000
--- a/pkgs/games/fflogs/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-let
-  version = "8.3.4";
-in { lib, appimageTools, fetchurl }:
-appimageTools.wrapType2 {
-  name = "fflogs";
-  src = fetchurl {
-    url = "https://github.com/RPGLogs/Uploaders-fflogs/releases/download/v${version}/fflogs-v${version}.AppImage";
-    sha256 = "uYV2uB0rjlzBJCtAknOPXHugA5JZVxToHICtZuNY/lE=";
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/RPGLogs/Uploaders-fflogs";
-    description = "Log uploader for fflogs.com";
-    license = with licenses; free;
-    platforms = with platforms; unix;
-    maintainers = with maintainers; [ bkaylor ];
-  };
-}
