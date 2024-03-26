From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] Avoid top-level `with ...;` in pkgs/tools/security/expliot/default.nix
Date: Tue, 26 Mar 2024 19:01:09 +0000
Message-ID: <299278.patch.cd8241077741@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/cd8241077741f208a39e43b799ad439a8a374044
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/expliot/default.nix | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/expliot/default.nix b/pkgs/tools/security/expliot/default.nix
index 88fd1cf84b61..04e7c27c4b9b 100644
--- a/pkgs/tools/security/expliot/default.nix
+++ b/pkgs/tools/security/expliot/default.nix
@@ -16,8 +16,28 @@ let
       });
     };
   };
+
+  inherit (py.pkgs)
+    aiocoap
+    awsiotpythonsdk
+    bluepy
+    buildPythonApplication
+    can
+    cmd2
+    cryptography
+    paho-mqtt
+    pyi2cflash
+    pymodbus
+    pynetdicom
+    pyparsing
+    pyserial
+    pyspiflash
+    pythonRelaxDepsHook
+    upnpy
+    xmltodict
+    zeroconf
+    ;
 in
-with py.pkgs;
 
 buildPythonApplication rec {
   pname = "expliot";
