From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.voip-utils: run tests
Date: Sat, 07 Sep 2024 03:53:37 +0000
Message-ID: <340250.patch.b6047c81a60f@nixpkgs.nixlore.dev>
In-Reply-To: <340250@nixpkgs.nixlore.dev>
References: <340250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340250/commits/b6047c81a60f18c54faeb9e7a56a42097835b3cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/voip-utils/default.nix | 3 ---
 pkgs/servers/home-assistant/default.nix                | 2 ++
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/voip-utils/default.nix b/pkgs/development/python-modules/voip-utils/default.nix
index b6c105ad9924..6cf7ebb9375d 100644
--- a/pkgs/development/python-modules/voip-utils/default.nix
+++ b/pkgs/development/python-modules/voip-utils/default.nix
@@ -34,9 +34,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # no tests as of v0.1.0
-  doCheck = false;
-
   meta = {
     changelog = "https://github.com/home-assistant-libs/voip-utils/blob/${src.rev}/CHANGELOG.md";
     description = "Voice over IP Utilities";
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 818b834349af..f1fa3e4920cc 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -360,6 +360,8 @@ let
           rev = "refs/tags/v${version}";
           hash = "sha256-PG4L6KphH9JIZO76cCN8eClFE2CneEIExlXS+x79k3U=";
         };
+        # tests were not implemented until version 0.2.0
+        doCheck = false;
       });
 
       vulcan-api = super.vulcan-api.overridePythonAttrs (oldAttrs: rec {
