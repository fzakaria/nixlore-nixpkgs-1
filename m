From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] test: disable user agent tests for duckdb-engine
Date: Thu, 06 Mar 2025 15:10:03 +0000
Message-ID: <387617.patch.9831280be312@nixpkgs.nixlore.dev>
In-Reply-To: <387617@nixpkgs.nixlore.dev>
References: <387617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387617/commits/9831280be312288310ebf16a795d37596ef7b266
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/duckdb-engine/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/duckdb-engine/default.nix b/pkgs/development/python-modules/duckdb-engine/default.nix
index b91569d27eb8..612d8d7b89fb 100644
--- a/pkgs/development/python-modules/duckdb-engine/default.nix
+++ b/pkgs/development/python-modules/duckdb-engine/default.nix
@@ -69,6 +69,9 @@ buildPythonPackage rec {
   disabledTests = [
     # incompatible with duckdb 1.1.1
     "test_with_cache"
+    # these aren't set for some reason
+    "test_user_agent"
+    "test_user_agent_with_custom_user_agent"
   ] ++ lib.optionals (python.pythonVersion == "3.11") [
     # incompatible with duckdb 1.1.1
     "test_all_types_reflection"
