From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn3: 20 -> 21
Date: Mon, 11 Mar 2024 16:57:00 +0000
Message-ID: <295058.patch.eff1b7e37372@nixpkgs.nixlore.dev>
In-Reply-To: <295058@nixpkgs.nixlore.dev>
References: <295058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295058/commits/eff1b7e37372c32f9c7ae2601ccc707dd3191718
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the changelog for openvpn3-linux: https://github.com/OpenVPN/openvpn3-linux/releases/tag/v21
I also upgraded openvpn3-core from 3.7.2 to 3.8.4: https://github.com/OpenVPN/openvpn3/compare/release/3.7.2...release/3.8.4
---
 pkgs/tools/networking/openvpn3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
index b6037d67d824..d8855ff318f0 100644
--- a/pkgs/tools/networking/openvpn3/default.nix
+++ b/pkgs/tools/networking/openvpn3/default.nix
@@ -25,20 +25,20 @@ let
   openvpn3-core = fetchFromGitHub {
     owner = "OpenVPN";
     repo = "openvpn3";
-    rev = "7590cb109349809b948e8edaeecabdbfe24e4b17";
-    hash = "sha256-S9D/FQa7HYj0FJnyb5dCrtgTH9Nf2nvtyp/VHiebq7I=";
+    rev = "release/3.8.4";
+    hash = "sha256-hn9gOU1ojTUSD3t+JZecztWsvLFN8BNNJL3Ihi/gTPE=";
   };
 in
 stdenv.mkDerivation rec {
   pname = "openvpn3";
   # also update openvpn3-core
-  version = "20";
+  version = "21";
 
   src = fetchFromGitHub {
     owner = "OpenVPN";
     repo = "openvpn3-linux";
     rev = "v${version}";
-    hash = "sha256-Weyb+rcx04mpDdcL7Qt4O+PvPf5MLPAP/Uy+8qoNXbQ=";
+    hash = "sha256-Vee1p6WzdAmQ5/FG6+rimc9LW2UIAf78naUD/udEhJ0=";
   };
 
   postPatch = ''
