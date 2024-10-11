From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3{11,12}Packages.uncompyle6: relax spark-parser dependency
Date: Fri, 11 Oct 2024 23:04:53 +0000
Message-ID: <348013.patch.7f99eb06fa4b@nixpkgs.nixlore.dev>
In-Reply-To: <348013@nixpkgs.nixlore.dev>
References: <348013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348013/commits/7f99eb06fa4bf7d2729104527ce5226b689fc3de
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uncompyle6/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/uncompyle6/default.nix b/pkgs/development/python-modules/uncompyle6/default.nix
index c539946f356e..ec2bcae39a03 100644
--- a/pkgs/development/python-modules/uncompyle6/default.nix
+++ b/pkgs/development/python-modules/uncompyle6/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     xdis
   ];
 
+  pythonRelaxDeps = [ "spark-parser" ];
+
   nativeCheckInputs = [
     nose
     pytestCheckHook
