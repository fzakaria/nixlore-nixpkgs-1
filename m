From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimevr: fix blank gui
Date: Mon, 12 May 2025 00:36:27 +0000
Message-ID: <406308.patch.1516bc0326f0@nixpkgs.nixlore.dev>
In-Reply-To: <406308@nixpkgs.nixlore.dev>
References: <406308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406308/commits/1516bc0326f08d28cba6d6358689597a2596df9a
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GUI is built with electron, changes to how electron is packaged in nixpkgs requires ELECTRON_FORCE_IS_PACKAGED to be set or the GUI doesn't render and crashes
---
 pkgs/by-name/sl/slimevr/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
index a9e94ebf6d51..8df8d0540255 100644
--- a/pkgs/by-name/sl/slimevr/package.nix
+++ b/pkgs/by-name/sl/slimevr/package.nix
@@ -119,7 +119,8 @@ rustPlatform.buildRustPackage rec {
     wrapProgram "$out/bin/slimevr" \
       --set JAVA_HOME "${slimevr-server.passthru.java.home}" \
       --set JAVA_TOOL_OPTIONS "${slimevr-server.passthru.javaOptions}" \
-      --add-flags "--launch-from-path ${slimevr-server}/share/slimevr"
+      --add-flags "--launch-from-path ${slimevr-server}/share/slimevr" \
+      --set ELECTRON_FORCE_IS_PACKAGED 1
   '';
 
   passthru.updateScript = ./update.sh;
