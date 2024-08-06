From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python311Packages.stups-fullstop: mark broken
Date: Tue, 06 Aug 2024 22:02:49 +0000
Message-ID: <332842.patch.bd2daec307b4@nixpkgs.nixlore.dev>
In-Reply-To: <332842@nixpkgs.nixlore.dev>
References: <332842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332842/commits/bd2daec307b4ec2500b90e2c49fa76f4186e8b2d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stups-fullstop/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/stups-fullstop/default.nix b/pkgs/development/python-modules/stups-fullstop/default.nix
index 2b4efbaacb2f..494c8ecf1e9e 100644
--- a/pkgs/development/python-modules/stups-fullstop/default.nix
+++ b/pkgs/development/python-modules/stups-fullstop/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  pythonAtLeast,
   requests,
   stups-cli-support,
   stups-zign,
@@ -43,5 +44,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/zalando-stups/stups-fullstop-cli";
     license = licenses.asl20;
     maintainers = [ maintainers.mschuwalow ];
+    # Uses regex patterns deprecated in 3.9:
+    #     re.error: global flags not at the start of the expression at ...
+    broken = pythonAtLeast "3.11";
   };
 }
