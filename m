From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mint-l-icons: Temporarily set dontCheckForBrokenSymlinks
Date: Sat, 08 Feb 2025 01:15:19 +0000
Message-ID: <380251.patch.5e69c8f295ca@nixpkgs.nixlore.dev>
In-Reply-To: <380251@nixpkgs.nixlore.dev>
References: <380251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380251/commits/5e69c8f295ca14ae11947531554e042bd5f9e802
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To unbreak nixosTests.cinnamon.
---
 pkgs/by-name/mi/mint-l-icons/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/mint-l-icons/package.nix b/pkgs/by-name/mi/mint-l-icons/package.nix
index 63692168c262..953fd87fdb6d 100644
--- a/pkgs/by-name/mi/mint-l-icons/package.nix
+++ b/pkgs/by-name/mi/mint-l-icons/package.nix
@@ -30,6 +30,8 @@ stdenvNoCC.mkDerivation rec {
     gtk3
   ];
 
+  # FIXME: https://hydra.nixos.org/build/287344480/nixlog/5
+  dontCheckForBrokenSymlinks = true;
   dontDropIconThemeCache = true;
 
   installPhase = ''
