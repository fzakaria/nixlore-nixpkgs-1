From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpris-timer: restrict platforms to linux
Date: Sun, 08 Dec 2024 23:04:14 +0000
Message-ID: <363397.patch.ee315f6a576c@nixpkgs.nixlore.dev>
In-Reply-To: <363397@nixpkgs.nixlore.dev>
References: <363397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363397/commits/ee315f6a576c893c97baa1e84ec5bd464fd9ae43
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e6d6fdcb8b2882933b87848c78869c7a3726e96)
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
