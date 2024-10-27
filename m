From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] open-webui: use opencv-python-headless and psycopg2-binary
Date: Sun, 27 Oct 2024 17:31:23 +0000
Message-ID: <351712.patch.d792caed67b3@nixpkgs.nixlore.dev>
In-Reply-To: <351712@nixpkgs.nixlore.dev>
References: <351712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351712/commits/d792caed67b354f5848cc9e74b58e8fe39b4259c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index e401e72d0ff3..b2b92282dc38 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -55,10 +55,6 @@ python3.pkgs.buildPythonApplication rec {
   pythonRelaxDeps = true;
 
   pythonRemoveDeps = [
-    # using `opencv4`
-    "opencv-python-headless"
-    # using `psycopg2` instead
-    "psycopg2-binary"
     "docker"
     "pytest"
     "pytest-docker"
@@ -97,14 +93,14 @@ python3.pkgs.buildPythonApplication rec {
     markdown
     nltk
     openai
-    opencv4
+    opencv-python-headless
     openpyxl
     pandas
     passlib
     peewee
     peewee-migrate
     psutil
-    psycopg2
+    psycopg2-binary
     pydub
     pyjwt
     pymilvus
