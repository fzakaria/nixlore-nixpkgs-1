From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python313Packages.langgraph-checkpoint: skip bulk update
Date: Fri, 07 Feb 2025 05:45:40 +0000
Message-ID: <379998.patch.903294155dd9@nixpkgs.nixlore.dev>
In-Reply-To: <379998@nixpkgs.nixlore.dev>
References: <379998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379998/commits/903294155dd95bd6fd69189cb5bff595f53389a2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph-checkpoint/default.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint/default.nix b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
index 7940cb7d15ce..02d936c7f17a 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
@@ -53,6 +53,9 @@ buildPythonPackage rec {
 
   passthru = {
     updateScript = langgraph-sdk.updateScript;
+
+    # multiple tags confuse the bulk updater
+    skipBulkUpdate = true;
   };
 
   meta = {
