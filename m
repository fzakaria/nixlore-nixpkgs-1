From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certbot-dns-inwx: 3.0.2 -> 3.0.3
Date: Sun, 15 Jun 2025 20:50:02 +0000
Message-ID: <417057.patch.aaa6f379af77@nixpkgs.nixlore.dev>
In-Reply-To: <417057@nixpkgs.nixlore.dev>
References: <417057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417057/commits/aaa6f379af77baa169cb373b4af22c4441db8237
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/certbot-dns-inwx/default.nix          | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certbot-dns-inwx/default.nix b/pkgs/development/python-modules/certbot-dns-inwx/default.nix
index b7627f60f3ce..f2feccfe7f7d 100644
--- a/pkgs/development/python-modules/certbot-dns-inwx/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-inwx/default.nix
@@ -6,18 +6,19 @@
   acme,
   certbot,
   inwx-domrobot,
+  idna,
 }:
 
 buildPythonPackage rec {
   pname = "certbot-dns-inwx";
-  version = "3.0.2";
+  version = "3.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oGGy990";
     repo = "certbot-dns-inwx";
     tag = "v${version}";
-    hash = "sha256-x4wDg36J9MvXXHBxUMCoHO3p6c3FKBBB879CpxG/1NA=";
+    hash = "sha256-bI/CSTYy/W1AwbxnBxhMp/yFnp68G25mTkNUbdNsRZ4=";
   };
 
   build-system = [ setuptools ];
@@ -28,6 +29,10 @@ buildPythonPackage rec {
     inwx-domrobot
   ];
 
+  optional-dependencies = {
+    idna = [ idna ];
+  };
+
   # Doesn't have any tests
   doCheck = false;
 
