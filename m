From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python313Packages.langgraph-checkpoint-postgres: skip bulk update
Date: Fri, 07 Feb 2025 05:45:41 +0000
Message-ID: <379998.patch.6b73d0375f4e@nixpkgs.nixlore.dev>
In-Reply-To: <379998@nixpkgs.nixlore.dev>
References: <379998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379998/commits/6b73d0375f4e8ff0288f4295d375bacddb1240ca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-checkpoint-postgres/default.nix   | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
index b5e0bb176e0e..a9ad0c18e686 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
@@ -85,6 +85,9 @@ buildPythonPackage rec {
 
   passthru = {
     updateScript = langgraph-sdk.updateScript;
+
+    # multiple tags confuse the bulk updater
+    skipBulkUpdate = true;
   };
 
   meta = {
