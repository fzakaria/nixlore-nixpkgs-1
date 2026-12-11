From: "mads256h" <mail@madsmogensen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ps3netsrv-go: init at 0.5.1
Date: Fri, 11 Dec 2026 11:45:27 +0000
Message-ID: <600748.patch.8742331b5e01@nixpkgs.nixlore.dev>
In-Reply-To: <600748@nixpkgs.nixlore.dev>
References: <600748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600748/commits/8742331b5e010894842f2bb648a684eca04b8e12
X-GitHub-Login: mads256h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update libchdr to newest git master, because ps3netsrv-go depends on a
function not available in the current version.
---
 pkgs/by-name/li/libchdr/package.nix      |  6 ++--
 pkgs/by-name/ps/ps3netsrv-go/package.nix | 38 ++++++++++++++++++++++++
 2 files changed, 41 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ps/ps3netsrv-go/package.nix

diff --git a/pkgs/by-name/li/libchdr/package.nix b/pkgs/by-name/li/libchdr/package.nix
index 453c20d9382c..a28ccf6c9731 100644
--- a/pkgs/by-name/li/libchdr/package.nix
+++ b/pkgs/by-name/li/libchdr/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "libchdr";
-  version = "0-unstable-2025-12-27";
+  version = "0-unstable-2026-12-11";
 
   src = fetchFromGitHub {
     owner = "rtissera";
     repo = "libchdr";
-    rev = "07a7dad23378b001f4ab174ef51bd6553f883edd";
-    hash = "sha256-FCZ442mDF/pO5sNHNcPtWxSOB8o3I0YwwNXzu1B2vVQ=";
+    rev = "72db197125ab29f1ef3bec4066884ec0e10851c8";
+    hash = "sha256-acBxiUhEc/PAaXzXCCBXuwUR3AN3Zh0innN3vyksXac=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ps/ps3netsrv-go/package.nix b/pkgs/by-name/ps/ps3netsrv-go/package.nix
new file mode 100644
index 000000000000..d2441cc93328
--- /dev/null
+++ b/pkgs/by-name/ps/ps3netsrv-go/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  autoPatchelfHook,
+  chdSupport ? true,
+  libchdr,
+}:
+buildGoModule (finalAttrs: {
+  pname = "ps3netsrv-go";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "xakep666";
+    repo = finalAttrs.pname;
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-r5cv8Jdr1oBwo0TsXzTF6+kCVCvmOu2B98xzUiloBVY=";
+  };
+
+  vendorHash = "sha256-L3x6fnwmVoqXRleiC1P2pVAJYdRvWoGbp3PrqRyWHrw=";
+
+  subPackages = [ "cmd/ps3netsrv-go" ];
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  runtimeDependencies = lib.optional chdSupport libchdr;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Alternative ps3netsrv implementation for installing games over network";
+    mainProgram = finalAttrs.pname;
+    homepage = "https://github.com/xakep666/${finalAttrs.pname}";
+    changelog = "https://github.com/xakep666/${finalAttrs.pname}/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
