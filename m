From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: fix relative path in code handling backup
Date: Mon, 19 Aug 2024 18:46:53 +0000
Message-ID: <335881.patch.36a456f157f2@nixpkgs.nixlore.dev>
In-Reply-To: <335881@nixpkgs.nixlore.dev>
References: <335881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335881/commits/36a456f157f26e4be15070e4a8101e1da14e61bf
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 pkgs/by-name/me/mealie/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 7cce5d54a650..5e49a9031a2d 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -112,6 +112,9 @@ pythonpkgs.buildPythonApplication rec {
 
     substituteInPlace mealie/db/init_db.py \
       --replace-fail 'PROJECT_DIR = ' "PROJECT_DIR = Path('$out') #"
+
+    substituteInPlace mealie/services/backups_v2/alchemy_exporter.py \
+      --replace-fail '"script_location", path.join(PROJECT_DIR, "alembic")' '"script_location", "${src}/alembic"'
   '';
 
   postInstall = let
