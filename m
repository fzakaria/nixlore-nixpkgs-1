From: "puqeko" <puqeko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] smartmontools: add missing deps for update-smart-drivedb
Date: Sat, 06 Jan 2024 15:13:41 +0000
Message-ID: <279178.patch.0412c150d0a9@nixpkgs.nixlore.dev>
In-Reply-To: <279178@nixpkgs.nixlore.dev>
References: <279178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279178/commits/0412c150d0a91a231f8b16457a574ac2e3aad018
X-GitHub-Login: puqeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build artifact `update-smart-drivedb` requires `curl` and `cat`
---
 pkgs/tools/system/smartmontools/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index 02c4340aded2..45e76b59251b 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -2,6 +2,8 @@
 , stdenv
 , fetchurl
 , autoreconfHook
+, coreutils
+, curl
 , enableMail ? false
 , gnused
 , hostname
@@ -18,7 +20,7 @@ let
     sha256 = "sha256-0dtLev4JjeHsS259+qOgg19rz4yjkeX4D3ooUgS4RTI=";
     name = "smartmontools-drivedb.h";
   };
-  scriptPath = lib.makeBinPath ([ gnused hostname ] ++ lib.optionals enableMail [ mailutils ]);
+  scriptPath = lib.makeBinPath ([ coreutils curl gnused hostname ] ++ lib.optionals enableMail [ mailutils ]);
 
 in
 stdenv.mkDerivation rec {
