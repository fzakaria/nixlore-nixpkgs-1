From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyload-ng: drop js2py due to CVE-2024-28397
Date: Tue, 15 Oct 2024 23:06:20 +0000
Message-ID: <348917.patch.2da7944d7b28@nixpkgs.nixlore.dev>
In-Reply-To: <348917@nixpkgs.nixlore.dev>
References: <348917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348917/commits/2da7944d7b28e7efb3a5d48a1ab58bbeb24df8de
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyload therefore now requires python3.12+
https://github.com/pyload/pyload/security/advisories/GHSA-r9pp-r4xf-597r
---
 pkgs/applications/networking/pyload-ng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/pyload-ng/default.nix b/pkgs/applications/networking/pyload-ng/default.nix
index aae05e4cf10b..2f614b6a4a7c 100644
--- a/pkgs/applications/networking/pyload-ng/default.nix
+++ b/pkgs/applications/networking/pyload-ng/default.nix
@@ -37,6 +37,7 @@ python3.pkgs.buildPythonApplication rec {
       certifi
       cheroot
       cryptography
+      dukpy
       filetype
       flask
       flask-babel
@@ -47,8 +48,7 @@ python3.pkgs.buildPythonApplication rec {
       pycurl
       semver
       setuptools
-    ]
-    ++ (if pythonOlder "3.12" then [ js2py ] else [ dukpy ]);
+    ];
 
   optional-dependencies = {
     plugins = with python3.pkgs; [
