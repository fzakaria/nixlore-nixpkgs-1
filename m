From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blockbuster: fix `checkPhase` on sandboxed Darwin
Date: Sun, 20 Apr 2025 21:10:55 +0000
Message-ID: <400390.patch.08c78807b5f5@nixpkgs.nixlore.dev>
In-Reply-To: <400390@nixpkgs.nixlore.dev>
References: <400390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400390/commits/08c78807b5f543d384f184ac8d163743039dd24f
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests perform socket I/O on localhost:
https://gist.github.com/al3xtjames/3846bfef79e73be3a6c369e8af918c80
---
 pkgs/development/python-modules/blockbuster/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/blockbuster/default.nix b/pkgs/development/python-modules/blockbuster/default.nix
index 2fee3087da58..0560a02915a6 100644
--- a/pkgs/development/python-modules/blockbuster/default.nix
+++ b/pkgs/development/python-modules/blockbuster/default.nix
@@ -36,6 +36,8 @@ buildPythonPackage rec {
     "test_ssl_socket"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "blockbuster" ];
 
   meta = {
