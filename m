From: "zspher" <66728045+zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rofi-calc: set mesonBuildType to release
Date: Fri, 13 Jun 2025 13:28:21 +0000
Message-ID: <416452.patch.9e3145ac37be@nixpkgs.nixlore.dev>
In-Reply-To: <416452@nixpkgs.nixlore.dev>
References: <416452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416452/commits/9e3145ac37bebd94049fdbfdcb5a92798efe491d
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-calc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ro/rofi-calc/package.nix b/pkgs/by-name/ro/rofi-calc/package.nix
index 2f4ec18b18ee..2ba4edfe0d2a 100644
--- a/pkgs/by-name/ro/rofi-calc/package.nix
+++ b/pkgs/by-name/ro/rofi-calc/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
     cairo
   ];
 
+  mesonBuildType = "release";
+
   postPatch = ''
     substituteInPlace src/calc.c --replace-fail \
       "qalc_binary = \"qalc\"" \
