From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapcast: 0.29.0 -> 0.30.0
Date: Tue, 21 Jan 2025 23:46:35 +0000
Message-ID: <375675.patch.71244e708a63@nixpkgs.nixlore.dev>
In-Reply-To: <375675@nixpkgs.nixlore.dev>
References: <375675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375675/commits/71244e708a636fd539c1816d185b1819fddb65c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 055f56037e6ed70bbbfe9a2be8c107deac0cc69f)
---
 pkgs/applications/audio/snapcast/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/snapcast/default.nix b/pkgs/applications/audio/snapcast/default.nix
index 534c95109272..bcb762223976 100644
--- a/pkgs/applications/audio/snapcast/default.nix
+++ b/pkgs/applications/audio/snapcast/default.nix
@@ -20,17 +20,18 @@
   pulseaudioSupport ? false,
   libpulseaudio,
   nixosTests,
+  openssl,
 }:
 
 stdenv.mkDerivation rec {
   pname = "snapcast";
-  version = "0.29.0";
+  version = "0.30.0";
 
   src = fetchFromGitHub {
     owner = "badaix";
     repo = "snapcast";
     rev = "v${version}";
-    hash = "sha256-FWOGBXYWLHHZhvC5/BpkDd70ZupzALZ3ks3qTcrtwKQ=";
+    hash = "sha256-EJgpZz4PnXfge0rkVH1F7cah+i9AvDJVSUVqL7qChDM=";
   };
 
   nativeBuildInputs = [
@@ -51,6 +52,7 @@ stdenv.mkDerivation rec {
       aixlog
       popl
       soxr
+      openssl
     ]
     ++ lib.optional pulseaudioSupport libpulseaudio
     ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib
