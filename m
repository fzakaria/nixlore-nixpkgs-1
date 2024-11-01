From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.hyppo: depend on `future` to allow importing `past`
Date: Fri, 01 Nov 2024 12:21:20 +0000
Message-ID: <352854.patch.4e0367b3cebe@nixpkgs.nixlore.dev>
In-Reply-To: <352854@nixpkgs.nixlore.dev>
References: <352854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352854/commits/4e0367b3cebe094ebb8857b6f44f82ec4f710080
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyppo/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/hyppo/default.nix b/pkgs/development/python-modules/hyppo/default.nix
index 58415779bcf7..e084e572ed41 100644
--- a/pkgs/development/python-modules/hyppo/default.nix
+++ b/pkgs/development/python-modules/hyppo/default.nix
@@ -8,6 +8,7 @@
   autograd,
   numba,
   numpy,
+  future,
   scikit-learn,
   scipy,
   matplotlib,
@@ -42,6 +43,7 @@ buildPythonPackage rec {
     numpy
     scikit-learn
     scipy
+    future
   ];
 
   nativeCheckInputs = [
@@ -49,6 +51,7 @@ buildPythonPackage rec {
     matplotlib
     seaborn
   ];
+
   pytestFlagsArray = [
     "hyppo"
   ];
