From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] datalad: 1.0.2 -> 1.1.1
Date: Tue, 23 Jul 2024 12:32:59 +0000
Message-ID: <329398.patch.7c2bc1f05a95@nixpkgs.nixlore.dev>
In-Reply-To: <329398@nixpkgs.nixlore.dev>
References: <329398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329398/commits/7c2bc1f05a95e19342cf27ae58478b5f4d3e369f
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes python 3.12 compat

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/version-management/datalad/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/datalad/default.nix b/pkgs/applications/version-management/datalad/default.nix
index 2b7d9eb032f9..4c1c2c39f2ff 100644
--- a/pkgs/applications/version-management/datalad/default.nix
+++ b/pkgs/applications/version-management/datalad/default.nix
@@ -2,13 +2,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "datalad";
-  version = "1.0.2";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "datalad";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-oq+DdlWcwjJSQdnqHlYCa9I7iSOKf+hI35Lcv/GM24c=";
+    hash = "sha256-Vw/RpMf+jnUijJ3GZ9nLk1IRWOADmM+jNtYl5Ba6uLg=";
   };
 
   nativeBuildInputs = [ installShellFiles git ];
@@ -32,7 +32,7 @@ python3.pkgs.buildPythonApplication rec {
     # requests-ftp # not in nixpkgs yet
 
     # downloaders
-    boto
+    boto3
     keyrings-alt
     keyring
     msgpack
