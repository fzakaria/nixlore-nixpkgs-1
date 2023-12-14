From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bcache-tools: don't patch path to /bin/sh
Date: Thu, 14 Dec 2023 17:17:14 +0000
Message-ID: <274264.patch.74461420f941@nixpkgs.nixlore.dev>
In-Reply-To: <274264@nixpkgs.nixlore.dev>
References: <274264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274264/commits/74461420f9412c02dff402b7701e303ba852c4cf
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make these udev rules not work in the systemd-based initrd,
which only has /bin/sh.
---
 pkgs/tools/filesystems/bcache-tools/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/filesystems/bcache-tools/default.nix b/pkgs/tools/filesystems/bcache-tools/default.nix
index f6dfdd84d8c4..58f6a05992e9 100644
--- a/pkgs/tools/filesystems/bcache-tools/default.nix
+++ b/pkgs/tools/filesystems/bcache-tools/default.nix
@@ -35,10 +35,6 @@ stdenv.mkDerivation rec {
     "UDEVLIBDIR=${placeholder "out"}/lib/udev/"
   ];
 
-  preBuild = ''
-    sed -e "s|/bin/sh|${bash}/bin/sh|" -i *.rules
-  '';
-
   preInstall = ''
     mkdir -p "$out/sbin" "$out/lib/udev/rules.d" "$out/share/man/man8"
   '';
