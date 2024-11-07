From: "jonboh" <jon.bosque.hernando@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: use selected package instead of pkgs.vector
Date: Thu, 07 Nov 2024 20:32:10 +0000
Message-ID: <354316.patch.f81a2c1514a0@nixpkgs.nixlore.dev>
In-Reply-To: <354316@nixpkgs.nixlore.dev>
References: <354316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354316/commits/f81a2c1514a05bb864698ee620cee9f80d759b9e
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/vector.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
index c68d546bb96c..7c69e790171f 100644
--- a/nixos/modules/services/logging/vector.nix
+++ b/nixos/modules/services/logging/vector.nix
@@ -27,7 +27,7 @@ in
 
   config = lib.mkIf cfg.enable {
     # for cli usage
-    environment.systemPackages = [ pkgs.vector ];
+    environment.systemPackages = [ cfg.package ];
 
     systemd.services.vector = {
       description = "Vector event and log aggregator";
@@ -40,7 +40,7 @@ in
           conf = format.generate "vector.toml" cfg.settings;
           validateConfig = file:
           pkgs.runCommand "validate-vector-conf" {
-            nativeBuildInputs = [ pkgs.vector ];
+            nativeBuildInputs = [ cfg.package ];
           } ''
               vector validate --no-environment "${file}"
               ln -s "${file}" "$out"
