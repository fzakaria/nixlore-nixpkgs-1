From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pymilter: remove unused libredirect, use substituteInPlace
Date: Thu, 27 Feb 2025 18:20:12 +0000
Message-ID: <385606.patch.3bc22fc35f39@nixpkgs.nixlore.dev>
In-Reply-To: <385606@nixpkgs.nixlore.dev>
References: <385606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385606/commits/3bc22fc35f398290bbe42f165f5aee0be23d94b8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymilter/default.nix          | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pymilter/default.nix b/pkgs/development/python-modules/pymilter/default.nix
index 60f00f40464f..eaeb815b55b9 100644
--- a/pkgs/development/python-modules/pymilter/default.nix
+++ b/pkgs/development/python-modules/pymilter/default.nix
@@ -5,8 +5,6 @@
   libmilter,
   berkeleydb,
   py3dns,
-  iana-etc,
-  libredirect,
   pyasyncore,
   setuptools,
 }:
@@ -26,24 +24,26 @@ buildPythonPackage rec {
   build-system = [
     setuptools
   ];
+
   buildInputs = [ libmilter ];
-  nativeCheckInputs = [ pyasyncore ];
+
+  nativeCheckInputs = [
+    pyasyncore
+  ];
+
   dependencies = [
     berkeleydb
     py3dns
   ];
 
   preBuild = ''
-    sed -i 's/import thread/import _thread as thread/' Milter/greylist.py
+    substituteInPlace Milter/greylist.py \
+      --replace-fail "import thread" "import _thread as thread"
   '';
 
-  # requires /etc/resolv.conf
   # testpolicy: requires makemap (#100419)
   #   using exec -a makemap smtpctl results in "unknown group smtpq"
   preCheck = ''
-    echo "nameserver 127.0.0.1" > resolv.conf
-    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/resolv.conf=$(realpath resolv.conf)
-    export LD_PRELOAD=${libredirect}/lib/libredirect.so
     sed -i '/testpolicy/d' test.py
     rm testpolicy.py
   '';
