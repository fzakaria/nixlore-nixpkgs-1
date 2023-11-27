From: "Robin Mattheussen" <me@romatthe.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: include ncurses6 in steam-fhs
Date: Mon, 27 Nov 2023 23:43:39 +0000
Message-ID: <270517.patch.4be2696da0ac@nixpkgs.nixlore.dev>
In-Reply-To: <270517@nixpkgs.nixlore.dev>
References: <270517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270517/commits/4be2696da0ac5ecd94e87eb57995d6e78290a401
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/fhsenv.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 8ba5087ef7fe..f491ac6ab414 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -222,6 +222,9 @@ in buildFHSEnv rec {
     libpsl
     nghttp2.lib
     rtmpdump
+
+    # Crusader Kings III
+    ncurses6 # for libtinfo.so.6
   ]
   # This needs to come from pkgs as the passed-in steam-runtime-wrapped may not be the same architecture
   ++ pkgs.steamPackages.steam-runtime-wrapped.overridePkgs
