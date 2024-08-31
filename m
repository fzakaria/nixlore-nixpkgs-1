From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.cirq-core: refactor
Date: Sat, 31 Aug 2024 07:43:13 +0000
Message-ID: <338568.patch.25e518ac6285@nixpkgs.nixlore.dev>
In-Reply-To: <338568@nixpkgs.nixlore.dev>
References: <338568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338568/commits/25e518ac628524ed23feb116763c510ffeb0a166
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cirq-core/default.nix      | 33 ++++++++++---------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/cirq-core/default.nix b/pkgs/development/python-modules/cirq-core/default.nix
index c436c208c255..b2cf178596b5 100644
--- a/pkgs/development/python-modules/cirq-core/default.nix
+++ b/pkgs/development/python-modules/cirq-core/default.nix
@@ -1,39 +1,38 @@
 {
   lib,
   stdenv,
-  buildPythonPackage,
-  pythonOlder,
-  fetchFromGitHub,
   attrs,
+  autoray ? null,
+  buildPythonPackage,
   duet,
+  fetchFromGitHub,
+  freezegun,
   matplotlib,
   networkx,
   numpy,
+  opt-einsum,
   pandas,
+  ply,
+  pylatex ? null,
+  pyquil ? null,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  quimb ? null,
   requests,
   scipy,
+  setuptools,
   sortedcontainers,
   sympy,
   tqdm,
   typing-extensions,
-  # Contrib requirements
   withContribRequires ? false,
-  autoray ? null,
-  opt-einsum,
-  ply,
-  pylatex ? null,
-  pyquil ? null,
-  quimb ? null,
-  # test inputs
-  pytestCheckHook,
-  freezegun,
-  pytest-asyncio,
 }:
 
 buildPythonPackage rec {
   pname = "cirq-core";
   version = "1.4.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
@@ -51,7 +50,9 @@ buildPythonPackage rec {
       --replace "matplotlib~=3.0" "matplotlib"
   '';
 
-  propagatedBuildInputs =
+  build-system = [ setuptools ];
+
+  dependencies =
     [
       attrs
       duet
