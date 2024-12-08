From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpris-timer: restrict platforms to linux
Date: Sun, 08 Dec 2024 03:37:07 +0000
Message-ID: <363042.patch.8e6d6fdcb8b2@nixpkgs.nixlore.dev>
In-Reply-To: <363042@nixpkgs.nixlore.dev>
References: <363042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363042/commits/8e6d6fdcb8b2882933b87848c78869c7a3726e96
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpris-timer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mpris-timer/package.nix b/pkgs/by-name/mp/mpris-timer/package.nix
index 2b1af2994b70..386d54e23ad6 100644
--- a/pkgs/by-name/mp/mpris-timer/package.nix
+++ b/pkgs/by-name/mp/mpris-timer/package.nix
@@ -72,5 +72,7 @@ buildGoModule rec {
       getchoo
     ];
     mainProgram = "mpris-timer";
+    # Always uses ALSA
+    platforms = lib.platforms.linux;
   };
 }
