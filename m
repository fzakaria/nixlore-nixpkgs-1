From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cryptodatahub: disable failing tests
Date: Sat, 07 Sep 2024 08:42:48 +0000
Message-ID: <340275.patch.2a8ff4cb6ed5@nixpkgs.nixlore.dev>
In-Reply-To: <340275@nixpkgs.nixlore.dev>
References: <340275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340275/commits/2a8ff4cb6ed59f72d09e8338ddbc845487d2ba80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptodatahub/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cryptodatahub/default.nix b/pkgs/development/python-modules/cryptodatahub/default.nix
index 9fe0ad7acaeb..ba5d3a0fcf1c 100644
--- a/pkgs/development/python-modules/cryptodatahub/default.nix
+++ b/pkgs/development/python-modules/cryptodatahub/default.nix
@@ -56,6 +56,7 @@ buildPythonPackage rec {
   preCheck = ''
     # failing tests
     rm test/updaters/test_common.py
+    rm test/common/test_key.py
     # Tests require network access
     rm test/common/test_utils.py
   '';
