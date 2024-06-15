From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python39.pkgs.hatch-vcs: only skip on failing pythons
Date: Sat, 15 Jun 2024 12:05:38 +0000
Message-ID: <320039.patch.b1264a006d1d@nixpkgs.nixlore.dev>
In-Reply-To: <320039@nixpkgs.nixlore.dev>
References: <320039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320039/commits/b1264a006d1d9793c9e04f3eabd6fc3b923a2e88
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatch-vcs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
index 0f3308445604..ec89847abc24 100644
--- a/pkgs/development/python-modules/hatch-vcs/default.nix
+++ b/pkgs/development/python-modules/hatch-vcs/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage rec {
     # incompatible with setuptools-scm>=7
     # https://github.com/ofek/hatch-vcs/issues/8
     "test_write"
+  ] ++ lib.optionals (pythonOlder "3.11") [
     # https://github.com/pypa/setuptools_scm/issues/1038, fixed in setuptools_scm@8.1.0
     "test_basic"
     "test_root"
