From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.proton-vpn-api-core: 0.36.6 -> 0.38.2
Date: Thu, 28 Nov 2024 15:51:41 +0000
Message-ID: <359877.patch.efa60da78920@nixpkgs.nixlore.dev>
In-Reply-To: <359877@nixpkgs.nixlore.dev>
References: <359877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359877/commits/efa60da789205e265acf47aca8892df4534273c0
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the package to the latest version and restrict the platforms
only to Linux. Officially there isn't any indication that this should
be supported by anything else other than Linux and our current builds
are failing for Darwin.
---
 .../python-modules/proton-vpn-api-core/default.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index a15bf540f4cc..5b5eee10365f 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "proton-vpn-api-core";
-  version = "0.36.6";
+  version = "0.38.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-vpn-api-core";
     rev = "v${version}";
-    hash = "sha256-LzABTSIa7guoAYv9scSm2edxeiSS7yMfJdZnAqXHtF0=";
+    hash = "sha256-ldIslr2qiwClQW6rWNbEAAkUbdJfCzvUIkCuoajP2M4=";
   };
 
   build-system = [
@@ -80,6 +80,7 @@ buildPythonPackage rec {
     description = "Acts as a facade to the other Proton VPN components, exposing a uniform API to the available Proton VPN services";
     homepage = "https://github.com/ProtonVPN/python-proton-vpn-api-core";
     license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ sebtm ];
   };
 }
