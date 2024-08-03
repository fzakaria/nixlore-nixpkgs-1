From: "tea" <tea@teatwig.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cve-bin-tool: fix dependencies
Date: Sat, 03 Aug 2024 16:19:30 +0000
Message-ID: <332021.patch.a4d5a0d249fb@nixpkgs.nixlore.dev>
In-Reply-To: <332021@nixpkgs.nixlore.dev>
References: <332021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332021/commits/a4d5a0d249fb0f92517906d066189fa289236c47
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* requests is no longer transitively provided
* toml is not required for python 3.11+

(cherry picked from commit e7182ec60cfd0dbca8f6c78d4f10d7cfbed01db6)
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
