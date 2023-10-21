From: "Frank Moda" <fmoda3@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] homebridge: init at 1.11.0
Date: Sat, 21 Oct 2023 01:17:53 +0000
Message-ID: <262427.patch.257c0b3921d4@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427/commits/257c0b3921d488e6e46e442ad6a2fd0f76ebb995
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebridge/package.nix | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ho/homebridge/package.nix

diff --git a/pkgs/by-name/ho/homebridge/package.nix b/pkgs/by-name/ho/homebridge/package.nix
new file mode 100644
index 000000000000..950cc87a715c
--- /dev/null
+++ b/pkgs/by-name/ho/homebridge/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  jq,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "homebridge";
+  version = "1.11.0";
+
+  src = fetchFromGitHub {
+    owner = "homebridge";
+    repo = "homebridge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-95wd3pVumz/KGZNjOHrSOUtI4vipeHRWK7D8e9Nzpyo=";
+  };
+
+  npmDepsHash = "sha256-fcahrKJXvEMosLbcZY6x/hklmAy4Dyf65xNfFPa4OpU=";
+
+  # Homebridge's clean phase attempts to install rimraf directly, which fails in nix builds
+  # rimraf is already in the declared dependencies, so we just don't need to do it.
+  # This will replace "npm install rimraf && rimraf lib/" with "rimraf lib/".
+  preBuild = ''
+    cat package.json | ${jq}/bin/jq '.scripts.clean = "rimraf lib/"' > package.json.tmp
+    mv package.json.tmp package.json
+  '';
+
+  meta = {
+    description = "Lightweight emulator of iOS HomeKit API";
+    homepage = "https://github.com/homebridge/homebridge";
+    license = lib.licenses.asl20;
+    mainProgram = "homebridge";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ fmoda3 ];
+  };
+})
