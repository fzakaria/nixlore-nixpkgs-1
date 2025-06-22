From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] v4l-utils: separate doc output for 6 MiB of html files
Date: Sun, 22 Jun 2025 17:08:26 +0000
Message-ID: <419046.patch.f70702ebb5a0@nixpkgs.nixlore.dev>
In-Reply-To: <419046@nixpkgs.nixlore.dev>
References: <419046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419046/commits/f70702ebb5a0506851d02496eb217a79e979ed52
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/v4l-utils/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
index f8b7697954bf..67f3ad828bf1 100644
--- a/pkgs/os-specific/linux/v4l-utils/default.nix
+++ b/pkgs/os-specific/linux/v4l-utils/default.nix
@@ -41,7 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wc9UnC7DzznrXse/FXMTSeYbJqIbXpY5IttCIzO64Zc=";
   };
 
-  outputs = [ "out" ] ++ lib.optional withUtils "lib" ++ [ "dev" ];
+  outputs =
+    [ "out" ]
+    ++ lib.optional withUtils "lib"
+    ++ [
+      "doc"
+      "dev"
+    ];
 
   mesonFlags = [
     (lib.mesonBool "v4l-utils" withUtils)
