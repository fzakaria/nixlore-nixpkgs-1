From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.nlopt: init
Date: Sun, 23 Mar 2025 22:46:12 +0000
Message-ID: <392544.patch.9d2808a3187d@nixpkgs.nixlore.dev>
In-Reply-To: <392544@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544/commits/9d2808a3187d503bce78d748ccab1ec3e6f1443a
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nlopt/default.nix | 5 +++++
 pkgs/top-level/python-packages.nix                | 2 ++
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/development/python-modules/nlopt/default.nix

diff --git a/pkgs/development/python-modules/nlopt/default.nix b/pkgs/development/python-modules/nlopt/default.nix
new file mode 100644
index 000000000000..55bfc2d2884c
--- /dev/null
+++ b/pkgs/development/python-modules/nlopt/default.nix
@@ -0,0 +1,5 @@
+{
+  toPythonModule,
+  pkgs,
+}:
+toPythonModule (pkgs.nlopt.override { withPython = true; })
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9abac7174fad..cce6ef086220 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10547,6 +10547,8 @@ self: super: with self; {
 
   nkdfu = callPackage ../development/python-modules/nkdfu { };
 
+  nlopt = callPackage ../development/python-modules/nlopt { };
+
   nlpcloud = callPackage ../development/python-modules/nlpcloud { };
 
   nlpo3 = callPackage ../development/python-modules/nlpo3 { };
