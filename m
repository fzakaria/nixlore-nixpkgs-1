From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python312Packages.kazoo: remove old unused test stuff
Date: Thu, 03 Apr 2025 21:35:50 +0000
Message-ID: <395862.patch.a7dcc8b8fab6@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/a7dcc8b8fab6f5ba3bc1908aa3ecfe9da682c18b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kazoo/default.nix          | 25 -------------------
 1 file changed, 25 deletions(-)

diff --git a/pkgs/development/python-modules/kazoo/default.nix b/pkgs/development/python-modules/kazoo/default.nix
index 21927ef81def..538e8e525601 100644
--- a/pkgs/development/python-modules/kazoo/default.nix
+++ b/pkgs/development/python-modules/kazoo/default.nix
@@ -2,12 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  six,
-  eventlet,
-  gevent,
-  mock,
-  coverage,
-  openjdk8_headless,
 }:
 
 buildPythonPackage rec {
@@ -20,27 +14,8 @@ buildPythonPackage rec {
     hash = "sha256-kFeWrk9MEr1OSukubl0BhDnmtWyM+7JIJTYuebIw2rE=";
   };
 
-  propagatedBuildInputs = [ six ];
-  buildInputs = [
-    eventlet
-    gevent
-    mock
-    coverage
-    openjdk8_headless
-  ];
-
-  # not really needed
-  preBuild = ''
-    sed -i '/flake8/d' setup.py
-  '';
-
-  preCheck = ''
-    sed -i 's/test_unicode_auth/noop/' kazoo/tests/test_client.py
-  '';
-
   # tests take a long time to run and leave threads hanging
   doCheck = false;
-  #ZOOKEEPER_PATH = "${pkgs.zookeeper}";
 
   meta = with lib; {
     homepage = "https://kazoo.readthedocs.org";
