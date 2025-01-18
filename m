From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/39] pythonPackages.pook: make it build with darwin sandbox
Date: Sat, 18 Jan 2025 21:06:18 +0000
Message-ID: <374888.patch.4913679a9267@nixpkgs.nixlore.dev>
In-Reply-To: <374888@nixpkgs.nixlore.dev>
References: <374888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374888/commits/4913679a9267920a8b3435990a306078e7476ce3
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pook/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pook/default.nix b/pkgs/development/python-modules/pook/default.nix
index 9b704e6b2e77..f168ad2bba50 100644
--- a/pkgs/development/python-modules/pook/default.nix
+++ b/pkgs/development/python-modules/pook/default.nix
@@ -53,6 +53,9 @@ buildPythonPackage rec {
     "tests/unit/interceptors/"
   ];
 
+  # Tests use sockets
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "HTTP traffic mocking and testing";
     homepage = "https://github.com/h2non/pook";
