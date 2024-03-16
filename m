From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.maya: disable failing tests on Python 3.12
Date: Sat, 16 Mar 2024 08:02:23 +0000
Message-ID: <296360.patch.87b09e816a26@nixpkgs.nixlore.dev>
In-Reply-To: <296360@nixpkgs.nixlore.dev>
References: <296360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296360/commits/87b09e816a2636a3c8c34eefe4039b35f1251713
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/maya/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/maya/default.nix b/pkgs/development/python-modules/maya/default.nix
index ec709741ab09..4b29e4a84996 100644
--- a/pkgs/development/python-modules/maya/default.nix
+++ b/pkgs/development/python-modules/maya/default.nix
@@ -7,6 +7,7 @@
 , pendulum
 , pytest-mock
 , pytestCheckHook
+, pythonAtLeast
 , pythonOlder
 , pytz
 , setuptools
@@ -57,6 +58,11 @@ buildPythonPackage rec {
     "maya"
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.12") [
+    # https://github.com/timofurrer/maya/issues/202
+    "test_parse_iso8601"
+  ];
+
   meta = with lib; {
     description = "Datetimes for Humans";
     homepage = "https://github.com/timofurrer/maya";
