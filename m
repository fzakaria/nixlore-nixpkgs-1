From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] altdns: refactor
Date: Sun, 14 Jan 2024 16:51:16 +0000
Message-ID: <280967.patch.0358cfe0b517@nixpkgs.nixlore.dev>
In-Reply-To: <280967@nixpkgs.nixlore.dev>
References: <280967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280967/commits/0358cfe0b517606c935626324f5dee2fe66b95fb
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altdns/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/al/altdns/package.nix b/pkgs/by-name/al/altdns/package.nix
index 7b019f35109b..839173efa64d 100644
--- a/pkgs/by-name/al/altdns/package.nix
+++ b/pkgs/by-name/al/altdns/package.nix
@@ -5,7 +5,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "altdns";
-  version = "unstable-2021-09-09";
+  version = "1.0.2-unstable-2021-09-09";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -15,23 +15,23 @@ python3.pkgs.buildPythonApplication {
     hash = "sha256-ElY6AZ7IBnOh7sRWNSQNmq7AYGlnjvYRn8/U+29BwWA=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
+  prePatch = ''
+    substituteInPlace requirements.txt \
+      --replace-fail "argparse" ""
+    substituteInPlace setup.py \
+      --replace-fail "argparse" ""
+  '';
+
+  build-system = with python3.pkgs; [
     setuptools
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     dnspython
     termcolor
     tldextract
   ];
 
-  prePatch = ''
-  substituteInPlace requirements.txt \
-    --replace "argparse" ""
-  substituteInPlace setup.py \
-    --replace "argparse" ""
-  '';
-
   postInstall = ''
     cp $src/words.txt $out/
   '';
