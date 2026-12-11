From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intel-lpmd: 0.1.0-unstable-2026-09-23 -> 0.1.1
Date: Fri, 11 Dec 2026 03:49:50 +0000
Message-ID: <600612.patch.87a9fc212f1e@nixpkgs.nixlore.dev>
In-Reply-To: <600612@nixpkgs.nixlore.dev>
References: <600612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600612/commits/87a9fc212f1ed9b0060b91fc5aa8471eb97c1ec5
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-lpmd/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-lpmd/package.nix b/pkgs/by-name/in/intel-lpmd/package.nix
index dbc77518cce0..dcc3ba0077f7 100644
--- a/pkgs/by-name/in/intel-lpmd/package.nix
+++ b/pkgs/by-name/in/intel-lpmd/package.nix
@@ -11,6 +11,7 @@
   systemdLibs,
   upower,
   coreutils,
+  versionCheckHook,
   configDirPrefix ? "/etc",
 }:
 let
@@ -18,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-lpmd";
-  version = "0.1.0-unstable-2026-09-23";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-lpmd";
-    rev = "9bf8b8de3ed11c301817814fef79b3161e6294b6";
-    hash = "sha256-mCR7ZGk79Hnl2zp8ywHSbi5Fk1ofNfsDt2joF61aHko=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3E5HJdUlpTYlB7wlfYVUaeI6xdClYuB+v4BeaATnwDQ=";
   };
 
   strictDeps = true;
@@ -60,6 +61,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     homepage = "https://github.com/intel/intel-lpmd";
     description = "Daemon that optimizes active idle power on Intel CPUs";
