From: "Jonas" <git@finkler.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.sirius: init at 7.6.0
Date: Fri, 30 Aug 2024 12:28:53 +0000
Message-ID: <338395.patch.c2f9a2c471a7@nixpkgs.nixlore.dev>
In-Reply-To: <338395@nixpkgs.nixlore.dev>
References: <338395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338395/commits/c2f9a2c471a7c372597b4e0b93740b56d2f849e3
X-GitHub-Login: Jonas-Finkler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index adf16544281c..5b289889f965 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14532,6 +14532,11 @@ self: super: with self; {
 
   sipyco = callPackage ../development/python-modules/sipyco { };
 
+  sirius = toPythonModule (pkgs.sirius.override {
+    enablePython = true;
+    pythonPackages = self;
+  });
+
   sismic = callPackage ../development/python-modules/sismic { };
 
   sisyphus-control = callPackage ../development/python-modules/sisyphus-control { };
