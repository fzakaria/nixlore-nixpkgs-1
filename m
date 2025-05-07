From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.django: adjust setuptools contraint
Date: Wed, 07 May 2025 22:53:14 +0000
Message-ID: <405083.patch.baf88e6866ba@nixpkgs.nixlore.dev>
In-Reply-To: <405083@nixpkgs.nixlore.dev>
References: <405083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405083/commits/baf88e6866ba0fb89a699235e867a6bac6cf9e89
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django/4.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/django/4.nix b/pkgs/development/python-modules/django/4.nix
index 166421f15e60..d842d4ef0060 100644
--- a/pkgs/development/python-modules/django/4.nix
+++ b/pkgs/development/python-modules/django/4.nix
@@ -93,6 +93,9 @@ buildPythonPackage rec {
 
   postPatch =
     ''
+      substituteInPlace pyproject.toml \
+        --replace-fail "setuptools>=75.8.1" setuptools
+
       substituteInPlace tests/utils_tests/test_autoreload.py \
         --replace "/usr/bin/python" "${python.interpreter}"
     ''
