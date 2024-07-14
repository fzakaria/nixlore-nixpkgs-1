From: "Albert Chae" <albertchae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcrq: 0.1.2 -> 0.2.1
Date: Sun, 14 Jul 2024 07:25:15 +0000
Message-ID: <327042.patch.1b7698864bf9@nixpkgs.nixlore.dev>
In-Reply-To: <327042@nixpkgs.nixlore.dev>
References: <327042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327042/commits/1b7698864bf9ced4137d6cb24660634cc5f81f40
X-GitHub-Login: albertchae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.2.0 added support for SIMD but it broke the build for non x86_64
machines, which was fixed in 0.2.1

Release announcement:
0.2.0 - https://lists.sr.ht/~librecast/librecast-announce/%3Cd2ef5c8b-7767-4e4b-afeb-58545bb4ddce@librecast.net%3E
0.2.1 - https://lists.sr.ht/~librecast/librecast-announce/%3CZpQYHCRw1bs7rOMi@karahi.gladserv.com%3E
---
 pkgs/development/libraries/lcrq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/lcrq/default.nix b/pkgs/development/libraries/lcrq/default.nix
index 3d1818cf779d..25589d28d955 100644
--- a/pkgs/development/libraries/lcrq/default.nix
+++ b/pkgs/development/libraries/lcrq/default.nix
@@ -5,14 +5,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "lcrq";
-  version = "0.1.2";
+  version = "0.2.1";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "librecast";
     repo = "lcrq";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-r4UiZ9oNDxF3rHMqg+1NLLjm6LPZtzgtZOs7pRe5SdQ=";
+    hash = "sha256-xhv1rU0CImd5vs0bMdF1eJZt2AToU/JhBsoCsCLdyyg=";
   };
 
   installFlags = [ "PREFIX=$(out)" ];
