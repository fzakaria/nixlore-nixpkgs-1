From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/34] pre-commit: Make python module in python3Packages
Date: Sat, 09 Nov 2024 20:02:26 +0000
Message-ID: <354836.patch.9adf3a756c8d@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836/commits/9adf3a756c8d2e2e6217d6f80f5558b3c3958fe4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 743beab3ace5..070054ea0e94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10470,6 +10470,10 @@ self: super: with self; {
 
   precisely = callPackage ../development/python-modules/precisely { };
 
+  pre-commit = toPythonModule (pkgs.pre-commit.override {
+    python3Packages = self;
+  });
+
   primp = callPackage ../development/python-modules/primp {
     inherit (pkgs.darwin.apple_sdk.frameworks) SystemConfiguration;
   };
