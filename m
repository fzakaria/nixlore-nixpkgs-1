From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pytest-benchmark: allow local networking on darwin
Date: Fri, 20 Dec 2024 23:56:20 +0000
Message-ID: <366961.patch.f5391431e87b@nixpkgs.nixlore.dev>
In-Reply-To: <366961@nixpkgs.nixlore.dev>
References: <366961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366961/commits/f5391431e87b09f8b247167938a08ef75b61d50a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-benchmark/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
index e66926d4c5cd..35f14ad921c9 100644
--- a/pkgs/development/python-modules/pytest-benchmark/default.nix
+++ b/pkgs/development/python-modules/pytest-benchmark/default.nix
@@ -48,6 +48,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytest_benchmark" ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     freezegun
     git
