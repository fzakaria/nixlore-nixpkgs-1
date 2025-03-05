From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.langgraph: skip failing tests
Date: Wed, 05 Mar 2025 14:24:15 +0000
Message-ID: <387309.patch.6b2edad081c3@nixpkgs.nixlore.dev>
In-Reply-To: <387309@nixpkgs.nixlore.dev>
References: <387309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387309/commits/6b2edad081c3e04745da031cb022c28b18ffb064
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langgraph/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
index 7b6eca4f8834..f99b92d1de14 100644
--- a/pkgs/development/python-modules/langgraph/default.nix
+++ b/pkgs/development/python-modules/langgraph/default.nix
@@ -90,6 +90,11 @@ let
       "ignore::DeprecationWarning"
     ];
 
+    disabledTestPaths = [
+      # psycopg.OperationalError: connection failed: connection to server at "127.0.0.1", port 5442 failed: Connection refused
+      # Is the server running on that host and accepting TCP/IP connections?
+      "tests/test_react_agent.py"
+    ];
   };
 in
 buildPythonPackage rec {
