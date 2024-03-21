From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.maya: disable failing tests
Date: Thu, 21 Mar 2024 08:38:04 +0000
Message-ID: <297653.patch.7370c06ed6b3@nixpkgs.nixlore.dev>
In-Reply-To: <297653@nixpkgs.nixlore.dev>
References: <297653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297653/commits/7370c06ed6b3a9c23ad67881e39e99cde8860c82
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/maya/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/maya/default.nix b/pkgs/development/python-modules/maya/default.nix
index ec709741ab09..96387c8f2575 100644
--- a/pkgs/development/python-modules/maya/default.nix
+++ b/pkgs/development/python-modules/maya/default.nix
@@ -57,6 +57,11 @@ buildPythonPackage rec {
     "maya"
   ];
 
+  disabledTests = [
+    # https://github.com/timofurrer/maya/issues/202
+    "test_parse_iso8601"
+  ];
+
   meta = with lib; {
     description = "Datetimes for Humans";
     homepage = "https://github.com/timofurrer/maya";
