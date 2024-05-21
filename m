From: "Dhananjay Balan" <mail@dbalan.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.boto3: version depends on python3Packages.botocore version
Date: Tue, 21 May 2024 21:07:36 +0000
Message-ID: <313488.patch.491cafe46fad@nixpkgs.nixlore.dev>
In-Reply-To: <313488@nixpkgs.nixlore.dev>
References: <313488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313488/commits/491cafe46fada62b9d5f0c3f909e5450c2fc75d8
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index f8b2422e6807..abf80b5b638e 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "boto3";
-  version = "1.34.109"; # N.B: if you change this, change botocore and awscli to a matching version
+  inherit (botocore) version; # N.B: botocore, boto3, awscli needs to be updated in lockstep, bump botocore version for updating these.
   pyproject = true;
 
   disabled = pythonOlder "3.8";
