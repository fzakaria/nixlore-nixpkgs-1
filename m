From: "Augusto Melo" <4723788+augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] refactor: use bultin test syntax
Date: Wed, 08 May 2024 20:51:58 +0000
Message-ID: <310201.patch.c441b2c6247c@nixpkgs.nixlore.dev>
In-Reply-To: <310201@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201/commits/c441b2c6247c2ceacb36d881fd3f0782fbf4e6cc
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/tools/networking/zap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
index 9c927644461b..17b849da7b7a 100644
--- a/pkgs/tools/networking/zap/default.nix
+++ b/pkgs/tools/networking/zap/default.nix
@@ -69,7 +69,7 @@ let
       #!${runtimeShell}
       export PATH="${lib.makeBinPath [ jre ]}:\$PATH"
       export JAVA_HOME='${jre}'
-      if ! [ -f "\$HOME/.ZAP/config.xml" ];then
+      if [[ ! -f "$HOME/.ZAP/config.xml" ]]; then
         mkdir -p "\$HOME/.ZAP"
         head -n 2 $out/share/${pname}/xml/config.xml > "\$HOME/.ZAP/config.xml"
         echo "<version>${version_tag}</version>" >> "\$HOME/.ZAP/config.xml"
