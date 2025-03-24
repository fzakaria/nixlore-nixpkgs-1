From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] xpra-html5: hooks in installPhase
Date: Mon, 24 Mar 2025 02:39:18 +0000
Message-ID: <392598.patch.2c7ec001e760@nixpkgs.nixlore.dev>
In-Reply-To: <392598@nixpkgs.nixlore.dev>
References: <392598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392598/commits/2c7ec001e760fe9c6bd64b3b282e5351e4163594
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/xp/xpra-html5/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
index d15c14e745eb..3150f3479982 100644
--- a/pkgs/by-name/xp/xpra-html5/package.nix
+++ b/pkgs/by-name/xp/xpra-html5/package.nix
@@ -22,7 +22,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     uglify-js
   ];
 
-  installPhase = "python $src/setup.py install $out /share/xpra/www /share/xpra/www";
+  installPhase = ''
+    runHook preInstall
+    python $src/setup.py install $out /share/xpra/www /share/xpra/www
+    runHook postInstall
+  '';
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
