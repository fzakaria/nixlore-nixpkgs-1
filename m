From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] netexec: remove some declared dependencies
Date: Tue, 09 Jan 2024 18:57:18 +0000
Message-ID: <279879.patch.ee64dd74118c@nixpkgs.nixlore.dev>
In-Reply-To: <279879@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879/commits/ee64dd74118c846c53eb528590105674848805bb
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/netexec/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/security/netexec/default.nix b/pkgs/tools/security/netexec/default.nix
index c94bfe4764f7..ed8ac330a11e 100644
--- a/pkgs/tools/security/netexec/default.nix
+++ b/pkgs/tools/security/netexec/default.nix
@@ -84,6 +84,14 @@ python.pkgs.buildPythonApplication rec {
   version = "1.1.0";
   pyproject = true;
   pythonRelaxDeps = true;
+  pythonRemoveDeps = [
+    # Lint
+    "ruff"
+    # Windows only dependency
+    "pyreadline"
+    # Fail to detect dev version requirement
+    "neo4j"
+  ];
 
   src = fetchFromGitHub {
     owner = "Pennyw0rth";
