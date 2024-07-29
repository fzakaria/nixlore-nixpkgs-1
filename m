From: "DCsunset" <DCsunset@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/gotify-server: update test
Date: Mon, 29 Jul 2024 23:00:08 +0000
Message-ID: <330956.patch.a191e88a1afd@nixpkgs.nixlore.dev>
In-Reply-To: <330956@nixpkgs.nixlore.dev>
References: <330956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330956/commits/a191e88a1afda4a731181943e1aab1c33a40fb62
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gotify-server.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/gotify-server.nix b/nixos/tests/gotify-server.nix
index c8d7fa172a7b..495b1c8e3443 100644
--- a/nixos/tests/gotify-server.nix
+++ b/nixos/tests/gotify-server.nix
@@ -9,7 +9,9 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
 
     services.gotify = {
       enable = true;
-      port = 3000;
+      environment = {
+        GOTIFY_SERVER_PORT = 3000;
+      };
     };
   };
 
