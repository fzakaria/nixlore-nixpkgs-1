From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flasgger: fix build
Date: Wed, 19 Mar 2025 17:05:52 +0000
Message-ID: <391322.patch.9425abcdffdf@nixpkgs.nixlore.dev>
In-Reply-To: <391322@nixpkgs.nixlore.dev>
References: <391322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391322/commits/9425abcdffdf1caf0df616dcc46d2779b3dc31c5
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

66209649883659e071b686d348de491774f57f23 updated the version without
updating the hash.

Also, both patches appear to be already applied.
---
 .../python-modules/flasgger/default.nix           | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/flasgger/default.nix b/pkgs/development/python-modules/flasgger/default.nix
index b7cb3821defc..dab9287e1b3e 100644
--- a/pkgs/development/python-modules/flasgger/default.nix
+++ b/pkgs/development/python-modules/flasgger/default.nix
@@ -25,22 +25,9 @@ buildPythonPackage rec {
     owner = "flasgger";
     repo = "flasgger";
     rev = "v${version}";
-    hash = "sha256-cYFMKZxpi69gVWqyZUltCL0ZwcfIABNsJKqAhN2TTSg=";
+    hash = "sha256-ULEf9DJiz/S2wKlb/vjGto8VCI0QDcm0pkU5rlOwtiE=";
   };
 
-  patches = [
-    (fetchpatch {
-      # flask 2.3 compat
-      url = "https://github.com/flasgger/flasgger/commit/ab77be7c6de1d4b361f0eacfa37290239963f890.patch";
-      hash = "sha256-ZbE5pPUP23nZAP/qcdeWkwzrZgqJSRES7oFta8U1uVQ=";
-    })
-    (fetchpatch {
-      # python 3.12 compat
-      url = "https://github.com/flasgger/flasgger/commit/6f5fcf24c1d816cf7ab529b3a8a764f86df4458d.patch";
-      hash = "sha256-37Es1sgBQ9qX3YHQYub4HJkSNTSt3MbtCfV+XdTQZyY=";
-    })
-  ];
-
   propagatedBuildInputs = [
     flask
     jsonschema
