From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.eventlet: disable tests again on darwin
Date: Thu, 06 Mar 2025 17:44:23 +0000
Message-ID: <387665.patch.d2337fc70804@nixpkgs.nixlore.dev>
In-Reply-To: <387665@nixpkgs.nixlore.dev>
References: <387665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387665/commits/d2337fc70804ed4e29b2d739d19317f8cdd62cb2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eventlet/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
index 130465894f71..d1b77c25920a 100644
--- a/pkgs/development/python-modules/eventlet/default.nix
+++ b/pkgs/development/python-modules/eventlet/default.nix
@@ -49,7 +49,8 @@ buildPythonPackage rec {
   ];
 
   # tests hang on pypy indefinitely
-  doCheck = !isPyPy;
+  # many tests fail on darwin and the remaining are generally flaky
+  doCheck = !isPyPy && stdenv.hostPlatform.isDarwin;
 
   preCheck = lib.optionalString doCheck ''
     echo "nameserver 127.0.0.1" > resolv.conf
