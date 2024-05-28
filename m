From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] jellyfin-web: use nodejs_20 to fix build
Date: Tue, 28 May 2024 07:25:38 +0000
Message-ID: <315279.patch.e560714f36eb@nixpkgs.nixlore.dev>
In-Reply-To: <315279@nixpkgs.nixlore.dev>
References: <315279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315279/commits/e560714f36ebeb47520bc1c90ac5e93b2dc51982
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jellyfin/web.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix
index a2437af14ee4..a8cbdb62ef9c 100644
--- a/pkgs/servers/jellyfin/web.nix
+++ b/pkgs/servers/jellyfin/web.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  nodejs_20,
   overrideSDK,
   fetchFromGitHub,
   buildNpmPackage,
@@ -22,7 +23,7 @@ let
       }
     else
       stdenv;
-  buildNpmPackage' = buildNpmPackage.override { stdenv = stdenv'; };
+  buildNpmPackage' = buildNpmPackage.override { stdenv = stdenv'; nodejs = nodejs_20; };
 in
 buildNpmPackage' rec {
   pname = "jellyfin-web";
