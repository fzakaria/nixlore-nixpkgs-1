From: "Fritz Mahnke" <fritz@mahnke.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux: 2.6.4 -> 2.6.6
Date: Sat, 20 Jan 2024 21:14:50 +0000
Message-ID: <282415.patch.66abf4c62b53@nixpkgs.nixlore.dev>
In-Reply-To: <282415@nixpkgs.nixlore.dev>
References: <282415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282415/commits/66abf4c62b533945c13b43128b0189b0e251c7d2
X-GitHub-Login: fmahnke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build error on GCC 13.
---
 pkgs/applications/emulators/fceux/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/fceux/default.nix b/pkgs/applications/emulators/fceux/default.nix
index 0225f76a2aaf..1c6663eeaa26 100644
--- a/pkgs/applications/emulators/fceux/default.nix
+++ b/pkgs/applications/emulators/fceux/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fceux";
-  version = "2.6.4";
+  version = "2.6.6";
 
   src = fetchFromGitHub {
     owner = "TASEmulators";
     repo = "fceux";
-    rev = "fceux-${finalAttrs.version}";
-    hash = "sha256-Q6r/iBlmi0z40+U6OLZCahS0io4IBBGZMP1mJH7szRM=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Wp23oLapMqQtL2DCkm2xX1vodtEr/XNSOErf3nrFRQs=";
   };
 
   nativeBuildInputs = [
