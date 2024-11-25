From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/29] certdump: mark broken on aarch64-darwin
Date: Mon, 25 Nov 2024 16:15:26 +0000
Message-ID: <359035.patch.79ff9e77efc1@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/79ff9e77efc1ebd990245d616ecfb891c0fe641d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd3d60b2edbb0333c8ae925d053cf56d0438c379)
---
 pkgs/by-name/ce/certdump/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ce/certdump/package.nix b/pkgs/by-name/ce/certdump/package.nix
index 8ca524a684fe..ad2312483c9c 100644
--- a/pkgs/by-name/ce/certdump/package.nix
+++ b/pkgs/by-name/ce/certdump/package.nix
@@ -35,5 +35,6 @@ buildDotnetModule rec {
     '';
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.baloo ];
+    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin;
   };
 }
