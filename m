From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openfortivpn: 1.22.1 -> 1.23.1
Date: Tue, 18 Feb 2025 15:18:56 +0000
Message-ID: <383130.patch.cfca2520cd19@nixpkgs.nixlore.dev>
In-Reply-To: <383130@nixpkgs.nixlore.dev>
References: <383130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383130/commits/cfca2520cd19ece9da40f5180d4d334bf06bec89
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfortivpn/package.nix | 26 +++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/openfortivpn/package.nix b/pkgs/by-name/op/openfortivpn/package.nix
index 147139d3d01d..6651f17ed167 100644
--- a/pkgs/by-name/op/openfortivpn/package.nix
+++ b/pkgs/by-name/op/openfortivpn/package.nix
@@ -9,17 +9,19 @@
   systemd,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   withPpp ? stdenv.hostPlatform.isLinux,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "openfortivpn";
-  version = "1.22.1";
+  version = "1.23.1";
 
   src = fetchFromGitHub {
     owner = "adrienverge";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-FhS4q8p1Q2Lu7xj2ZkUbJcMWvRSn+lqFdYqBNYB3V1E=";
+    tag = "v${version}";
+    hash = "sha256-Pv9v7e5xPTIrgqldBDtTFxW+aIjbxSeu0sQ9n6HjO9w=";
   };
 
   # we cannot write the config file to /etc and as we don't need the file, so drop it
@@ -51,12 +53,22 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
     description = "Client for PPP+SSL VPN tunnel services";
     homepage = "https://github.com/adrienverge/openfortivpn";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ madjar ];
-    platforms = with platforms; linux ++ darwin;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ madjar ];
+    platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "openfortivpn";
   };
 }
