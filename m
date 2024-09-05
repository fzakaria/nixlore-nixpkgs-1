From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3PackagesWithNumpy2: init
Date: Thu, 05 Sep 2024 00:16:09 +0000
Message-ID: <339657.patch.40a5e572b930@nixpkgs.nixlore.dev>
In-Reply-To: <339657@nixpkgs.nixlore.dev>
References: <339657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339657/commits/40a5e572b930bf96fdcb2f7512288415abdb196d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want a version of the Python package set using numpy_2 to be
available in the cache. Recursing into the attribute set makes Hydra
build it.
---
 pkgs/top-level/all-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e44930b5a1f..d38c868af993 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16771,6 +16771,14 @@ with pkgs;
   python2Packages = dontRecurseIntoAttrs python27Packages;
   python3Packages = dontRecurseIntoAttrs python312Packages;
 
+  # make Hydra build a version of the Python package set with numpy_2
+  python3WithNumpy2 = python3.override {
+    packageOverrides = self: super: {
+      numpy = self.numpy_2;
+    };
+  };
+  python3PackagesWithNumpy2 = recurseIntoAttrs python3WithNumpy2.pkgs;
+
   pypy = pypy2;
   pypy2 = pypy27;
   pypy3 = pypy39;
