From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] python312Packages.scipy: build against numpy_2 by default
Date: Fri, 30 Aug 2024 06:40:53 +0000
Message-ID: <338334.patch.8af6020650e3@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334/commits/8af6020650e3eab1351f702ecf5f51603a98e88d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36dcac04277e..31492e521eec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14204,7 +14204,9 @@ self: super: with self; {
 
   scikit-tda = callPackage ../development/python-modules/scikit-tda { };
 
-  scipy = callPackage ../development/python-modules/scipy { };
+  scipy = callPackage ../development/python-modules/scipy {
+    numpy = numpy_2;
+  };
 
   scmrepo = callPackage ../development/python-modules/scmrepo { };
 
