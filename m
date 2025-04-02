From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dri-pkgconfig-stub: hardcode version
Date: Wed, 02 Apr 2025 20:39:22 +0000
Message-ID: <395590.patch.c6da9ecb2766@nixpkgs.nixlore.dev>
In-Reply-To: <395590@nixpkgs.nixlore.dev>
References: <395590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395590/commits/c6da9ecb276698059e5f2d7e1fe56c759dfe95b0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dri-pkgconfig-stub/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/dri-pkgconfig-stub/package.nix b/pkgs/by-name/dr/dri-pkgconfig-stub/package.nix
index 9b5b5265882a..74afbaba49ec 100644
--- a/pkgs/by-name/dr/dri-pkgconfig-stub/package.nix
+++ b/pkgs/by-name/dr/dri-pkgconfig-stub/package.nix
@@ -6,11 +6,13 @@
 writeTextFile {
   name = "dri-pkgconfig-stub";
 
+  # Version intentionally hardcoded to avoid rebuilds on Mesa updates.
+  # If anything ever requires a newer version, this can simply be bumped manually.
   text = ''
     dridriverdir=${mesa.driverLink}/lib/dri
 
     Name: dri
-    Version: ${mesa.version}
+    Version: 25.0
     Description: Nixpkgs graphics driver path stub
   '';
 
