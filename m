From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensnitch-ui: fix runtime crash this broke in PR #370048 / commit 293f832365699e6e028737ac1ad35b7428c97da5, as the packaging python package is now required at runtime
Date: Thu, 09 Jan 2025 12:20:17 +0000
Message-ID: <372352.patch.6029d36956d2@nixpkgs.nixlore.dev>
In-Reply-To: <372352@nixpkgs.nixlore.dev>
References: <372352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372352/commits/6029d36956d21b7a636f50edecb52f7452ec5a44
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensnitch-ui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opensnitch-ui/package.nix b/pkgs/by-name/op/opensnitch-ui/package.nix
index 74440f506d7b..094625d846de 100644
--- a/pkgs/by-name/op/opensnitch-ui/package.nix
+++ b/pkgs/by-name/op/opensnitch-ui/package.nix
@@ -34,6 +34,7 @@ python311Packages.buildPythonApplication rec {
   propagatedBuildInputs = with python311Packages; [
     grpcio-tools
     notify2
+    packaging
     pyasn
     pyinotify
     pyqt5
