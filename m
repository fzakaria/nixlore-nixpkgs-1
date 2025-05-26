From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tinyproxy: fix incorrect doc example
Date: Mon, 26 May 2025 15:57:36 +0000
Message-ID: <411151.patch.b58bd58ee845@nixpkgs.nixlore.dev>
In-Reply-To: <411151@nixpkgs.nixlore.dev>
References: <411151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411151/commits/b58bd58ee845802d36f1a009ed310236ac30a72f
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be a Nix expression, but was not.
---
 nixos/modules/services/networking/tinyproxy.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/tinyproxy.nix b/nixos/modules/services/networking/tinyproxy.nix
index c174a4872629..1a6697c51e58 100644
--- a/nixos/modules/services/networking/tinyproxy.nix
+++ b/nixos/modules/services/networking/tinyproxy.nix
@@ -46,12 +46,12 @@ in
         default = { };
         example = lib.literalExpression ''
           {
-            Port 8888;
-            Listen 127.0.0.1;
-            Timeout 600;
-            Allow 127.0.0.1;
-            Anonymous = ['"Host"' '"Authorization"'];
-            ReversePath = '"/example/" "http://www.example.com/"';
+            Port = 8888;
+            Listen = "127.0.0.1";
+            Timeout = 600;
+            Allow = "127.0.0.1";
+            Anonymous = ["\"Host\"" "\"Authorization\""];
+            ReversePath = "\"/example/\"" "\"http://www.example.com/\"";
           }
         '';
         type = lib.types.submodule (
