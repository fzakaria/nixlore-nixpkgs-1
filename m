From: "Philip Kranz" <pk@pmlk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch: Fix wrapper arguments in mkLibretroCore
Date: Wed, 24 Jan 2024 22:00:11 +0000
Message-ID: <283616.patch.214229b26dbf@nixpkgs.nixlore.dev>
In-Reply-To: <283616@nixpkgs.nixlore.dev>
References: <283616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283616/commits/214229b26dbf2c05bf0cfa679bbd0c06c479bb76
X-GitHub-Login: talanis85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a bug where the wrapper would always append a parameter
"installPhase".
---
 pkgs/applications/emulators/retroarch/mkLibretroCore.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/retroarch/mkLibretroCore.nix b/pkgs/applications/emulators/retroarch/mkLibretroCore.nix
index bc457d0cb702..7523288bd28d 100644
--- a/pkgs/applications/emulators/retroarch/mkLibretroCore.nix
+++ b/pkgs/applications/emulators/retroarch/mkLibretroCore.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation ({
 
     install -Dt ${coreDir} ${coreFilename}
     makeWrapper ${retroarch}/bin/retroarch $out/bin/${mainProgram} \
-      --add-flags "-L ${coreDir}/${coreFilename} $@"
+      --add-flags "-L ${coreDir}/${coreFilename}"
 
     runHook postInstall
   '';
