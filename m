From: "lain ping tool" <35755164+l1npengtul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ai/airwindows/package.nix
Date: Tue, 07 Jan 2025 14:13:57 +0000
Message-ID: <371817.patch.e0d82c699c07@nixpkgs.nixlore.dev>
In-Reply-To: <371817@nixpkgs.nixlore.dev>
References: <371817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371817/commits/e0d82c699c070d833916017f39ec9b511ff65548
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nicoo <nicoo@mur.at>
---
 pkgs/by-name/ai/airwindows/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
index 98f83349d318..ac0bd3f3714e 100644
--- a/pkgs/by-name/ai/airwindows/package.nix
+++ b/pkgs/by-name/ai/airwindows/package.nix
@@ -66,9 +66,12 @@ stdenv.mkDerivation {
   ];
 
   installPhase = ''
-    mkdir -p $out/lib/vst/airwindows
+    runHook preInstall
 
+    mkdir -p $out/lib/vst/airwindows
     find "$PWD" -type f -name "*.so" -exec install -Dm755 {} $out/lib/vst/airwindows \;
+
+    runHook postInstall
   '';
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
