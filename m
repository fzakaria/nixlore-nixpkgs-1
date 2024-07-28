From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cve-bin-tool: fix dependencies
Date: Sun, 28 Jul 2024 13:43:00 +0000
Message-ID: <330653.patch.e7182ec60cfd@nixpkgs.nixlore.dev>
In-Reply-To: <330653@nixpkgs.nixlore.dev>
References: <330653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330653/commits/e7182ec60cfd0dbca8f6c78d4f10d7cfbed01db6
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* requests is no longer transitively provided
* toml is not required for python 3.11+
---
 pkgs/tools/security/cve-bin-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
index b269cd362f2b..e2b36b4edf96 100644
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ b/pkgs/tools/security/cve-bin-tool/default.nix
@@ -19,10 +19,10 @@
 , pytestCheckHook
 , python-gnupg
 , pyyaml
+, requests
 , rich
 , rpmfile
 , setuptools
-, toml
 , xmlschema
 , zstandard
 , reportlab
@@ -64,10 +64,10 @@ buildPythonApplication rec {
     plotly
     python-gnupg
     pyyaml
+    requests
     rich
     rpmfile
     setuptools
-    toml
     xmlschema
     zstandard
   ];
