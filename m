From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] jo: enable installCheck
Date: Sat, 17 May 2025 17:52:09 +0000
Message-ID: <408071.patch.7786d6d3d17b@nixpkgs.nixlore.dev>
In-Reply-To: <408071@nixpkgs.nixlore.dev>
References: <408071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408071/commits/7786d6d3d17b92d5abe0c24cb8f9ddb097fe97e1
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jo/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/jo/jo/package.nix b/pkgs/by-name/jo/jo/package.nix
index 1a0e0c67d3e2..47a95cb32547 100644
--- a/pkgs/by-name/jo/jo/package.nix
+++ b/pkgs/by-name/jo/jo/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   pandoc,
   pkg-config,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -27,6 +28,16 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "-v";
+  postInstallCheck = ''
+    $out/bin/jo -V > /dev/null
+    seq 1 10 | $out/bin/jo -a | grep '^\[1,2,3,4,5,6,7,8,9,10\]$' > /dev/null
+  '';
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
