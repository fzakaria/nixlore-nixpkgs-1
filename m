From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ma: fix build on Darwin and other platforms
Date: Sun, 11 May 2025 15:54:16 +0000
Message-ID: <406204.patch.32cff2c6f55b@nixpkgs.nixlore.dev>
In-Reply-To: <406204@nixpkgs.nixlore.dev>
References: <406204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406204/commits/32cff2c6f55bb88a4b20526e54be8d3dbbb04484
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build script hardcoded gcc, move to $CC to fix build on Darwin and other
platforms.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ma/ma/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/ma/package.nix b/pkgs/by-name/ma/ma/package.nix
index 50063cca5c35..348fa940e320 100644
--- a/pkgs/by-name/ma/ma/package.nix
+++ b/pkgs/by-name/ma/ma/package.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation {
     tclPackages.tk
   ];
 
+  postPatch = ''
+    substituteInPlace build \
+      --replace-fail 'gcc' '$CC'
+  '';
+
   buildPhase = ''
     runHook preBuild
     ./build
