From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] friture: 0.49-unstable-2024-06-02 -> 0.51
Date: Mon, 02 Sep 2024 15:44:33 +0000
Message-ID: <339037.patch.142b9489e1cc@nixpkgs.nixlore.dev>
In-Reply-To: <339037@nixpkgs.nixlore.dev>
References: <339037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339037/commits/142b9489e1ccaac2165b252dda83410ed06373c3
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/friture/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fr/friture/package.nix b/pkgs/by-name/fr/friture/package.nix
index a0649dd72803..9f729bda96f3 100644
--- a/pkgs/by-name/fr/friture/package.nix
+++ b/pkgs/by-name/fr/friture/package.nix
@@ -7,20 +7,18 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "friture";
-  version = "0.49-unstable-2024-06-02";
+  version = "0.51";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tlecomte";
-    repo = pname;
-    rev = "405bffa585ece0cb535c32d0f4f6ace932b40103";
-    hash = "sha256-4xvIlRuJ7WCFj1dEyvO9UOsye70nFlWjb9XU0owwgiM=";
+    repo = "friture";
+    rev = "v${version}";
+    hash = "sha256-1Swkk7bhQTSo17Gj0i1VNiIt+fSXgDIeWfJ9LpoUEHg=";
   };
 
-  pythonRelaxDeps = true;
-
   postPatch = ''
-    sed -i -e '/packages=\[/a "friture.playback",' pyproject.toml
+    sed -i -e 's/==.*"/"/' -e '/packages=\[/a "friture.playback",' pyproject.toml
   '';
 
   nativeBuildInputs =
