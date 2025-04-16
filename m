From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inkcut: 2.1.5 -> 2.1.6
Date: Wed, 16 Apr 2025 13:39:22 +0000
Message-ID: <399216.patch.b0eac382e2e1@nixpkgs.nixlore.dev>
In-Reply-To: <399216@nixpkgs.nixlore.dev>
References: <399216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399216/commits/b0eac382e2e168b1a5c59337f83d88d441ce5de4
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this may make inkcut refuse to start if you have old stuff
in you `~/.config/inkcut`, but that seems like an upstream problem,
https://github.com/inkcut/inkcut/issues/398
---
 pkgs/by-name/in/inkcut/package.nix | 26 ++------------------------
 1 file changed, 2 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/in/inkcut/package.nix b/pkgs/by-name/in/inkcut/package.nix
index 8388db0abcc6..9fcc2c5dc567 100644
--- a/pkgs/by-name/in/inkcut/package.nix
+++ b/pkgs/by-name/in/inkcut/package.nix
@@ -9,37 +9,15 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "inkcut";
-  version = "2.1.5";
+  version = "2.1.6";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-S5IrNWVoUp1w+P7DrKlOUOyY3Q16CHSct9ndZOB3UpU=";
+    hash = "sha256-qfgzJTFr4VTV/x4PVnUKJzIndfjXB8z2jTWLXvadBuY=";
   };
 
-  patches = [
-    # fix opening the extension on inkscape 1.2
-    # https://github.com/inkcut/inkcut/pull/340
-    (fetchpatch {
-      url = "https://github.com/inkcut/inkcut/commit/d5d5d0ab3c588c576b668f4c7b07a10609ba2fd0.patch";
-      hash = "sha256-szfiOujuV7OOwYK/OU51m9FK6dzkbWds+h0cr5dGIg4=";
-    })
-    # fix loading a document from stdin (as used from the extension)
-    # https://github.com/inkcut/inkcut/issues/341
-    (fetchpatch {
-      url = "https://github.com/inkcut/inkcut/commit/748ab4157f87afec37dadd715094e87d02c9c739.patch";
-      hash = "sha256-ZGiwZru2bUYu749YSz5vxmGwLTAoYIAsafcX6PmdbYo=";
-      revert = true;
-    })
-    # fix distutils deprecation error
-    # https://github.com/inkcut/inkcut/pull/343
-    (fetchpatch {
-      url = "https://github.com/inkcut/inkcut/commit/9fb95204981bcc51401a1bc10caa02d1fae0d6cb.patch";
-      hash = "sha256-nriys7IWPGykZjVz+DIDsE9Tm40DewkHQlIUaxFwtzM=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace inkcut/device/transports/printer/plugin.py \
       --replace ", 'lpr', " ", '${cups}/bin/lpr', "
