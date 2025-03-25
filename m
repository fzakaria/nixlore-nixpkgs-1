From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fetchsvn: add `unpacked` to passthru to match `fetchurl`
Date: Tue, 25 Mar 2025 01:45:59 +0000
Message-ID: <392938.patch.1c852e3eb2c9@nixpkgs.nixlore.dev>
In-Reply-To: <392938@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938/commits/1c852e3eb2c95cbc0fac2ca2e539b038a4118085
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchsvn/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
index 70df66af82ab..d108bb03b2de 100644
--- a/pkgs/build-support/fetchsvn/default.nix
+++ b/pkgs/build-support/fetchsvn/default.nix
@@ -52,7 +52,7 @@ in
 if hash != "" && sha256 != "" then
   throw "Only one of sha256 or hash can be set"
 else
-  stdenvNoCC.mkDerivation {
+  stdenvNoCC.mkDerivation (finalAttrs: {
     name = name_;
     builder = ./builder.sh;
     nativeBuildInputs = [
@@ -82,4 +82,10 @@ else
 
     impureEnvVars = lib.fetchers.proxyImpureEnvVars;
     inherit preferLocalBuild;
-  }
+
+    passthru = {
+      unpacked = lib.removeAttrs finalAttrs.finalPackage [ "unpacked" ] // {
+        passthru = removeAttrs finalAttrs.finalPackage.passthru [ "unpacked" ];
+      };
+    };
+  })
