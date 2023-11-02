From: "Vinetos" <contact@vinetos.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minizincide: qt: Add plugin path to wrapper's environment
Date: Thu, 02 Nov 2023 18:50:57 +0000
Message-ID: <265073.patch.2bec093c4683@nixpkgs.nixlore.dev>
In-Reply-To: <265073@nixpkgs.nixlore.dev>
References: <265073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265073/commits/2bec093c46830aed7b6d19009754af6f7a801d8b
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/minizinc/ide.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
index d7b3e3ada3cc..dffb283da241 100644
--- a/pkgs/development/tools/minizinc/ide.nix
+++ b/pkgs/development/tools/minizinc/ide.nix
@@ -8,7 +8,7 @@ mkDerivation rec {
     owner = "MiniZinc";
     repo = "MiniZincIDE";
     rev = version;
-    sha256 = "sha256-NUGQmOkdnEZq+wr/VhjSR/IBwF565U4QlTkmpjOYJes=";
+    sha256 = "sha256-Fwt4zuIKwurCx0EriwSOea4zAJ7Bmr8Stt0dQ8Ux0cs=";
     fetchSubmodules = true;
   };
 
@@ -20,7 +20,7 @@ mkDerivation rec {
   dontWrapQtApps = true;
 
   postInstall = ''
-    wrapProgram $out/bin/MiniZincIDE --prefix PATH ":" ${lib.makeBinPath [ minizinc ]}
+    wrapProgram $out/bin/MiniZincIDE --prefix PATH ":" ${lib.makeBinPath [ minizinc ]} --set QT_QPA_PLATFORM_PLUGIN_PATH "${qtbase.bin}/lib/qt-${qtbase.version}/plugins/platforms"
   '';
 
   meta = with lib; {
