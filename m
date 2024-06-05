From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sway-contrib.grimshot: add bash shell-completion
Date: Wed, 05 Jun 2024 19:48:11 +0000
Message-ID: <317541.patch.e42936c2fec4@nixpkgs.nixlore.dev>
In-Reply-To: <317541@nixpkgs.nixlore.dev>
References: <317541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317541/commits/e42936c2fec4fecf1bb00aa3d9a3e44b935e9de8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aceaa9eddb1cd2ec6389a622bbe9192757d4c3c3)
---
 pkgs/applications/misc/sway-contrib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/sway-contrib/default.nix b/pkgs/applications/misc/sway-contrib/default.nix
index 2b53fa305537..05127f05e20a 100644
--- a/pkgs/applications/misc/sway-contrib/default.nix
+++ b/pkgs/applications/misc/sway-contrib/default.nix
@@ -47,6 +47,7 @@ grimshot = stdenvNoCC.mkDerivation {
   buildInputs = [ bash ];
   installPhase = ''
     installManPage grimshot.1
+    installShellCompletion --cmd grimshot grimshot-completion.bash
 
     install -Dm 0755 grimshot $out/bin/grimshot
     wrapProgram $out/bin/grimshot --set PATH \
