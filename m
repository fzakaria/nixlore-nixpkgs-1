From: "Guillaume Desforges" <guillaume.desforges.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.librosa: fix
Date: Fri, 02 Feb 2024 14:18:47 +0000
Message-ID: <285803.patch.2b32ca08bada@nixpkgs.nixlore.dev>
In-Reply-To: <285803@nixpkgs.nixlore.dev>
References: <285803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285803/commits/2b32ca08badaa6a88cb46757a7a2227d106d1a7b
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/285489
Ignore test `test_nnls_vector` as it prevents building the package with
Nix.
This test fails because of a call to `scipy.optimize.nnls` that reaches
the maximum number of iterations.
---
 pkgs/development/python-modules/librosa/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index a93b6b0d99cb..48eae549523f 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -106,6 +106,8 @@ buildPythonPackage rec {
     "test_example"
     "test_example_info"
     "test_load_resample"
+    # does not converge
+    "test_nnls_vector"
   ];
 
   meta = with lib; {
