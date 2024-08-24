From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marge-bot: fix tests
Date: Sat, 24 Aug 2024 12:39:24 +0000
Message-ID: <337004.patch.ba93772e3742@nixpkgs.nixlore.dev>
In-Reply-To: <337004@nixpkgs.nixlore.dev>
References: <337004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337004/commits/ba93772e3742aa4d4eb4da9d0a70a3f34749aecf
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marge-bot/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/marge-bot/package.nix b/pkgs/by-name/ma/marge-bot/package.nix
index f5946f4b7ed1..efa387042406 100644
--- a/pkgs/by-name/ma/marge-bot/package.nix
+++ b/pkgs/by-name/ma/marge-bot/package.nix
@@ -35,6 +35,9 @@ python3.pkgs.buildPythonApplication rec {
     # test broken when run under Nix:
     #   "unittest.mock.InvalidSpecError: Cannot spec a Mock object."
     "test_get_mr_ci_status"
+    # broken because of an incorrect assertion:
+    #   "AttributeError: 'has_calls' is not a valid assertion."
+    "test_reapprove"
   ];
   disabledTestPaths = [
     # test errors due to API mismatch in test setup:
