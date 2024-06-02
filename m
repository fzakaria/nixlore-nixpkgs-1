From: "Alex" <12470950+alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] gaphor: 2.8.2 -> 2.26.0 Add @WolfangAukang's explanation for disabling the tests
Date: Sun, 02 Jun 2024 14:59:44 +0000
Message-ID: <316688.patch.a81e522e91ea@nixpkgs.nixlore.dev>
In-Reply-To: <316688@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688/commits/a81e522e91eac3c2c970a72e531ad089bae265f7
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/better-exceptions/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
index be3efcdb5e43..15c2f9d800e2 100644
--- a/pkgs/development/python-modules/better-exceptions/default.nix
+++ b/pkgs/development/python-modules/better-exceptions/default.nix
@@ -9,6 +9,8 @@ buildPythonPackage rec {
   version = "0.3.3";
   format = "setuptools";
 
+  # As noted by @WolfangAukang, some check files need to be disabled because of various errors, same with some tests.
+  # After disabling and running the build, no tests are collected.
   doCheck = false;
 
   src = fetchPypi {
