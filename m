From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rundeck-cli: fix missing `java.logging` module
Date: Thu, 10 Jul 2025 08:34:37 +0000
Message-ID: <423987.patch.3f4418f79d24@nixpkgs.nixlore.dev>
In-Reply-To: <423987@nixpkgs.nixlore.dev>
References: <423987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423987/commits/3f4418f79d24ce04decc6871e1e472e8d3704129
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rundeck-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ru/rundeck-cli/package.nix b/pkgs/by-name/ru/rundeck-cli/package.nix
index 7de143781188..7133be4c9825 100644
--- a/pkgs/by-name/ru/rundeck-cli/package.nix
+++ b/pkgs/by-name/ru/rundeck-cli/package.nix
@@ -11,6 +11,9 @@
 let
   jre11_minimal_headless = jre11_minimal.override {
     jdk = jdk11_headless;
+    modules = [
+      "java.logging"
+    ];
   };
 in
 stdenv.mkDerivation (finalAttrs: {
