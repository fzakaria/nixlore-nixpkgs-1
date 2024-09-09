From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam/fhsenv: use normal curl
Date: Mon, 09 Sep 2024 08:06:38 +0000
Message-ID: <340710.patch.15fc16d6c40b@nixpkgs.nixlore.dev>
In-Reply-To: <340710@nixpkgs.nixlore.dev>
References: <340710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340710/commits/15fc16d6c40b5d8486d3b435f97c95274857ebe4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Steam Runtime can handle any curl version:
https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/libcurl-compat/README.md?ref_type=heads

And nix-built applications run from Steam will start exploding on this after staging-next
because we're finally building our curl with versioned symbols.
---
 pkgs/games/steam/fhsenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index b7489c236353..e9bde7ded90e 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -126,7 +126,7 @@ in buildFHSEnv rec {
     xorg.libSM
     xorg.libICE
     gnome2.GConf
-    curlWithGnuTls
+    curl
     nspr
     nss
     cups
