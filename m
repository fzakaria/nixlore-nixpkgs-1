From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.smtpdfix: fix darwin sandbox build
Date: Sun, 27 Apr 2025 09:48:33 +0000
Message-ID: <402244.patch.0b1bf2d815c0@nixpkgs.nixlore.dev>
In-Reply-To: <402244@nixpkgs.nixlore.dev>
References: <402244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402244/commits/0b1bf2d815c0903c6a2480d55df5d414264eeb1b
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smtpdfix/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/smtpdfix/default.nix b/pkgs/development/python-modules/smtpdfix/default.nix
index e808c507d9a3..e0aa9ec2b9f2 100644
--- a/pkgs/development/python-modules/smtpdfix/default.nix
+++ b/pkgs/development/python-modules/smtpdfix/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage rec {
     "test_missing_certs"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "SMTP server for use as a pytest fixture for testing";
     homepage = "https://github.com/bebleo/smtpdfix";
