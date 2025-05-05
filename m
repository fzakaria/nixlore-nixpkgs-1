From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wrapio: remove 'with lib'
Date: Mon, 05 May 2025 10:28:15 +0000
Message-ID: <404333.patch.1304eef92d48@nixpkgs.nixlore.dev>
In-Reply-To: <404333@nixpkgs.nixlore.dev>
References: <404333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404333/commits/1304eef92d48aee229df5cd070f3fa3b782734e9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wrapio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wrapio/default.nix b/pkgs/development/python-modules/wrapio/default.nix
index 000aa8030400..e31055b4da41 100644
--- a/pkgs/development/python-modules/wrapio/default.nix
+++ b/pkgs/development/python-modules/wrapio/default.nix
@@ -22,11 +22,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "wrapio" ];
 
-  meta = with lib; {
+  meta = {
     description = "Handling event-based streams";
     homepage = "https://github.com/Exahilosys/wrapio";
     changelog = "https://github.com/Exahilosys/wrapio/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sfrijters ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sfrijters ];
   };
 }
