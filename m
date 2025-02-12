From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos-rebuild-ng: add missing autospec
Date: Wed, 12 Feb 2025 18:06:26 +0000
Message-ID: <381511.patch.5485a051be4b@nixpkgs.nixlore.dev>
In-Reply-To: <381511@nixpkgs.nixlore.dev>
References: <381511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381511/commits/5485a051be4bac12d34e73cbebeab53b430f6ee8
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
index a3a6824871ff..a62ee2355153 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
@@ -105,7 +105,7 @@ def test_remote_from_name(monkeypatch: MonkeyPatch) -> None:
 
     # get_qualified_name doesn't work because getpass is aliased to another
     # function
-    with patch(f"{p.__name__}.getpass", return_value="password"):
+    with patch(f"{p.__name__}.getpass", autospec=True, return_value="password"):
         monkeypatch.setenv("NIX_SSHOPTS", "-f foo -b bar -t")
         assert m.Remote.from_arg("user@localhost", True, True) == m.Remote(
             "user@localhost",
