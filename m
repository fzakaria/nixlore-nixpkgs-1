From: "nixdrin" <146267602+nixdrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron-bin: add pciutils to electronLibPath
Date: Thu, 19 Oct 2023 22:05:03 +0000
Message-ID: <262153.patch.503e176e3d3a@nixpkgs.nixlore.dev>
In-Reply-To: <262153@nixpkgs.nixlore.dev>
References: <262153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262153/commits/503e176e3d3a218a48b9d8819c4b044a8bfa218a
X-GitHub-Login: nixdrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpci.so is needed at runtime to detect GPU vendor/device IDs properly,
so that Chromium's blocklists that workaround various GPU driver bugs
can be applied correctly.
---
 pkgs/development/tools/electron/binary/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index f7e8f6461a4c..cbd908098965 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -24,6 +24,7 @@
 , xorg
 , pango
 , systemd
+, pciutils
 }:
 
 version: hashes:
@@ -92,6 +93,7 @@ let
     xorg.libXrandr
     xorg.libxkbfile
     pango
+    pciutils
     stdenv.cc.cc.lib
     systemd
   ]
