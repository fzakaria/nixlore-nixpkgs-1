From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ciscoPacketTracer8: allow overriding src
Date: Wed, 14 May 2025 18:46:15 +0000
Message-ID: <407113.patch.a9b34fee683e@nixpkgs.nixlore.dev>
In-Reply-To: <407113@nixpkgs.nixlore.dev>
References: <407113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407113/commits/a9b34fee683e7620c004d845dc529b4b0bddc897
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a67194f905f0b41d072e0485a2574feb44df5ba9)
---
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index f21558d9de36..4f0801c984b5 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -25,6 +25,7 @@
   copyDesktopItems,
   makeDesktopItem,
   version ? "8.2.2",
+  packetTracerSource ? null,
 }:
 
 let
@@ -43,11 +44,15 @@ let
     name = "ciscoPacketTracer8-unwrapped";
     inherit version;
 
-    src = requireFile {
-      name = names.${version};
-      hash = hashes.${version};
-      url = "https://www.netacad.com";
-    };
+    src =
+      if (packetTracerSource != null) then
+        packetTracerSource
+      else
+        requireFile {
+          name = names.${version};
+          hash = hashes.${version};
+          url = "https://www.netacad.com";
+        };
 
     buildInputs =
       [
