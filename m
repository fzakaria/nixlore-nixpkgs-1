From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pygtail: 0.8.0 -> 0.14.0
Date: Mon, 04 Nov 2024 13:40:14 +0000
Message-ID: <353645.patch.0d9236eb1807@nixpkgs.nixlore.dev>
In-Reply-To: <353645@nixpkgs.nixlore.dev>
References: <353645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353645/commits/0d9236eb1807ba08dbbb4f2943ffa61c5b305137
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bgreenlee/pygtail/compare/0.8.0...0.14.0
---
 pkgs/development/python-modules/pygtail/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pygtail/default.nix b/pkgs/development/python-modules/pygtail/default.nix
index a2d4a41c80ae..150421587aef 100644
--- a/pkgs/development/python-modules/pygtail/default.nix
+++ b/pkgs/development/python-modules/pygtail/default.nix
@@ -6,21 +6,16 @@
 
 buildPythonPackage rec {
   pname = "pygtail";
-  version = "0.8.0";
+  version = "0.14.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bgreenlee";
     repo = pname;
     rev = version;
-    sha256 = "1f8qlijiwn10jxg1bsi6q42fznbg8rw039yaxfh6rzbaj2gaxbz1";
+    sha256 = "sha256-TlXTlxeGDd+elGpMjxcJCmRuJmp5k9xj6MrViRzcST4=";
   };
 
-  # remove at next bump, tag is one commit early for 0.8.0
-  postPatch = ''
-    substituteInPlace pygtail/core.py \
-      --replace 0.7.0 0.8.0
-  '';
 
   meta = with lib; {
     description = "Library for reading log file lines that have not been read";
