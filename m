From: "puqeko" <puqeko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add gpg
Date: Sat, 06 Jan 2024 15:13:42 +0000
Message-ID: <279178.patch.ccb2ac2d9300@nixpkgs.nixlore.dev>
In-Reply-To: <279178@nixpkgs.nixlore.dev>
References: <279178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279178/commits/ccb2ac2d93003d57a4326756faeefb2f0b8e2171
X-GitHub-Login: puqeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/smartmontools/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index 45e76b59251b..91958ff739a4 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -6,6 +6,7 @@
 , curl
 , enableMail ? false
 , gnused
+, gnupg
 , hostname
 , mailutils
 , IOKit
@@ -20,7 +21,7 @@ let
     sha256 = "sha256-0dtLev4JjeHsS259+qOgg19rz4yjkeX4D3ooUgS4RTI=";
     name = "smartmontools-drivedb.h";
   };
-  scriptPath = lib.makeBinPath ([ coreutils curl gnused hostname ] ++ lib.optionals enableMail [ mailutils ]);
+  scriptPath = lib.makeBinPath ([ coreutils curl gnupg gnused hostname ] ++ lib.optionals enableMail [ mailutils ]);
 
 in
 stdenv.mkDerivation rec {
