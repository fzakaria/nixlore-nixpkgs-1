From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.coredis: enable fixVersioneerSourcesHook
Date: Wed, 18 Jun 2025 13:55:29 +0000
Message-ID: <417859.patch.4d6204ade1a0@nixpkgs.nixlore.dev>
In-Reply-To: <417859@nixpkgs.nixlore.dev>
References: <417859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417859/commits/4d6204ade1a06836d4159dbf20003d0d79f2c36d
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coredis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/coredis/default.nix b/pkgs/development/python-modules/coredis/default.nix
index 8a955a192973..f9ed6ede8b55 100644
--- a/pkgs/development/python-modules/coredis/default.nix
+++ b/pkgs/development/python-modules/coredis/default.nix
@@ -14,6 +14,7 @@
   redis,
   typing-extensions,
   wrapt,
+  fixVersioneerSourcesHook,
 }:
 
 buildPythonPackage rec {
@@ -26,6 +27,7 @@ buildPythonPackage rec {
     repo = "coredis";
     tag = version;
     hash = "sha256-5Ho9X2VCOwKo079M2ReJ93jqEpG2ZV6vKM5/qrgzjxM=";
+    nativeBuildInputs = [ fixVersioneerSourcesHook ];
   };
 
   postPatch = ''
