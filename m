From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] tlaplusToolbox: Use runPhase to run a phase manually
Date: Mon, 25 Mar 2024 23:26:28 +0000
Message-ID: <299045.patch.ed204c3eb56b@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/ed204c3eb56b2b6a28b0a370c739aba15c44223a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't assume if a phase is a Bash function or a Bash variable.
---
 pkgs/applications/science/logic/tlaplus/toolbox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/tlaplus/toolbox.nix b/pkgs/applications/science/logic/tlaplus/toolbox.nix
index 288ddc06806a..6cfa85d3e128 100644
--- a/pkgs/applications/science/logic/tlaplus/toolbox.nix
+++ b/pkgs/applications/science/logic/tlaplus/toolbox.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     cp -r "$src" "$out/toolbox"
     chmod -R +w "$out/toolbox"
 
-    fixupPhase
+    runPhase fixupPhase
     gappsWrapperArgsHook
 
     patchelf \
