From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] refurb: Disable another failing test
Date: Tue, 15 Oct 2024 22:47:53 +0000
Message-ID: <348907.patch.1d4fc45269ca@nixpkgs.nixlore.dev>
In-Reply-To: <348907@nixpkgs.nixlore.dev>
References: <348907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348907/commits/1d4fc45269ca8fc86a0e479ff8b1434b246154b1
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/development/tools/refurb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/refurb/default.nix b/pkgs/development/tools/refurb/default.nix
index 83c0e04b1829..275039b601a3 100644
--- a/pkgs/development/tools/refurb/default.nix
+++ b/pkgs/development/tools/refurb/default.nix
@@ -44,6 +44,7 @@ python3Packages.buildPythonApplication rec {
 
   disabledTests = [
     "test_checks" # broken because new mypy release added new checks
+    "test_mypy_consistence" # broken by new mypy release
   ];
 
   pythonImportsCheck = [
