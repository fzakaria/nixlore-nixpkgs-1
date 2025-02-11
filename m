From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] coqPackages.corn: 8.19 -> 8.20
Date: Tue, 11 Feb 2025 16:49:58 +0000
Message-ID: <381221.patch.1a227e18b8d6@nixpkgs.nixlore.dev>
In-Reply-To: <381221@nixpkgs.nixlore.dev>
References: <381221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381221/commits/1a227e18b8d6d6d381ac6aeb2c4592d79455bcb0
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/corn/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/coq-modules/corn/default.nix b/pkgs/development/coq-modules/corn/default.nix
index 05da9b148cb5..a6f8ab00d043 100644
--- a/pkgs/development/coq-modules/corn/default.nix
+++ b/pkgs/development/coq-modules/corn/default.nix
@@ -14,6 +14,10 @@
   defaultVersion =
     with lib.versions;
     lib.switch coq.coq-version [
+      {
+        case = (range "8.18" "8.20");
+        out = "8.20.0";
+      }
       {
         case = (range "8.17" "8.20");
         out = "8.19.0";
@@ -42,6 +46,7 @@
     "8.16.0".sha256 = "sha256-ZE/EEIndxHfo/9Me5NX4ZfcH0ZAQ4sRfZY7LRZfLXBQ=";
     "8.18.0".sha256 = "sha256-ow3mfarZ1PvBGf5WLnI8LdF3E+8A6fN7cOcXHrZJLo0=";
     "8.19.0".sha256 = "sha256-h5MlfRuv2hTbxGmpLUEGQO1YqQTwUNEHZzCfvdOU1TA=";
+    "8.20.0".sha256 = "sha256-tl68REU6xTbSOzhPucQPd9A3YnnaMNbSY8gl4Seyp10=";
   };
 
   configureScript = "./configure.sh";
