From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg_activity: disable for Python older than 3.8
Date: Mon, 04 Mar 2024 22:30:45 +0000
Message-ID: <293338.patch.52d32188ebca@nixpkgs.nixlore.dev>
In-Reply-To: <293338@nixpkgs.nixlore.dev>
References: <293338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293338/commits/52d32188ebca1c5bb2657034caa637492050f469
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.7 has reached EOL
https://github.com/dalibo/pg_activity/commit/59b93ed112853205d10448255582796d6fda0883
---
 pkgs/development/tools/database/pg_activity/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/pg_activity/default.nix b/pkgs/development/tools/database/pg_activity/default.nix
index 64ec04af8096..32fdeae69e2f 100644
--- a/pkgs/development/tools/database/pg_activity/default.nix
+++ b/pkgs/development/tools/database/pg_activity/default.nix
@@ -3,7 +3,7 @@
 python3Packages.buildPythonApplication rec {
   pname = "pg_activity";
   version = "3.5.0";
-  disabled = python3Packages.pythonOlder "3.6";
+  disabled = python3Packages.pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "dalibo";
