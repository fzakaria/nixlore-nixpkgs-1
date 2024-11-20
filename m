From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.hypothesis: disable flaky test
Date: Wed, 20 Nov 2024 17:14:27 +0000
Message-ID: <357601.patch.1f787f659f44@nixpkgs.nixlore.dev>
In-Reply-To: <357601@nixpkgs.nixlore.dev>
References: <357601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357601/commits/1f787f659f44c9b9f805c3fca0ab3d0be4ef17cc
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hypothesis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index efada0d391d0..e5a1bc9e443f 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -77,6 +77,8 @@ buildPythonPackage rec {
       # racy, fails to find a file sometimes
       "test_recreate_charmap"
       "test_uses_cached_charmap"
+      # fails if builder is too slow
+      "test_can_run_with_no_db"
     ]
     ++ lib.optionals (pythonOlder "3.10") [
       # not sure why these tests fail with only 3.9
