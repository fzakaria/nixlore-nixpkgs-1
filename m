From: "Thomas Dy" <thatsmydoing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/certmgr: make tests pass
Date: Wed, 05 Feb 2025 20:01:55 +0000
Message-ID: <379688.patch.d924d6635fe8@nixpkgs.nixlore.dev>
In-Reply-To: <379688@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688/commits/d924d6635fe846aa8a532394c1c0e419b5c9cfe6
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/certmgr.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
index 44d4af92017a..1bee1cab3a84 100644
--- a/nixos/tests/certmgr.nix
+++ b/nixos/tests/certmgr.nix
@@ -36,8 +36,7 @@ let
           owner = "nginx";
           path = "/var/ssl/${host}-ca.pem";
         };
-        label = "www_ca";
-        profile = "three-month";
+        profile = "default";
         remote = "localhost:8888";
         auth_key_file = toString authKey;
       };
@@ -168,7 +167,12 @@ let
 
             systemd.services.nginx.wantedBy = lib.mkForce [ ];
 
-            systemd.services.certmgr.after = [ "cfssl.service" ];
+            systemd.services.certmgr.after = [
+              "cfssl.service"
+              # make sure nginx starts up first so we can check that certmgr
+              # restarts it
+              "nginx.service"
+            ];
             services.certmgr = {
               enable = true;
               inherit svcManager;
