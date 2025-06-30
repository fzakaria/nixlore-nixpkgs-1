From: "marceichler" <marc.eichler@fougel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentrack: add neuralnet tracker by incuding onnxruntime
Date: Mon, 30 Jun 2025 15:08:50 +0000
Message-ID: <421270.patch.a22250261d4c@nixpkgs.nixlore.dev>
In-Reply-To: <421270@nixpkgs.nixlore.dev>
References: <421270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421270/commits/a22250261d4c86a295ed1dfcd2a42034e10bc87e
X-GitHub-Login: MarcEichler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/opentrack/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
index 86c892452ab2..1c77c8382996 100644
--- a/pkgs/applications/misc/opentrack/default.nix
+++ b/pkgs/applications/misc/opentrack/default.nix
@@ -20,6 +20,7 @@
   fetchurl,
   fetchpatch,
   wineWowPackages,
+  onnxruntime,
 }:
 let
   version = "2023.3.0";
@@ -66,6 +67,7 @@ mkDerivation {
     libXdmcp
     libevdev
     aruco
+    onnxruntime
   ] ++ lib.optionals pkgs.stdenv.targetPlatform.isx86_64 [ wineWowPackages.stable ];
 
   env.NIX_CFLAGS_COMPILE = "-Wall -Wextra -Wpedantic -ffast-math -O3";
