From: "Kamilla Ova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ookla-speedtest: add mainProgram
Date: Mon, 05 Feb 2024 14:19:10 +0000
Message-ID: <286498.patch.d8e4fd4b7ecf@nixpkgs.nixlore.dev>
In-Reply-To: <286498@nixpkgs.nixlore.dev>
References: <286498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286498/commits/d8e4fd4b7ecfddf1a36033e61590489de5390429
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ookla-speedtest/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ookla-speedtest/default.nix b/pkgs/tools/networking/ookla-speedtest/default.nix
index b08769b6ca1d..e36d5f7f1777 100644
--- a/pkgs/tools/networking/ookla-speedtest/default.nix
+++ b/pkgs/tools/networking/ookla-speedtest/default.nix
@@ -1,6 +1,8 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenvNoCC, fetchurl }:
 
 let
+  stdenv = stdenvNoCC;
+
   pname = "ookla-speedtest";
   version = "1.2.0";
 
@@ -51,5 +53,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     maintainers = with maintainers; [ kranzes ];
     platforms = lib.attrNames srcs;
+    mainProgram = "speedtest";
   };
 }
