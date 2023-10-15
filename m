From: "Florian Warzecha" <liketechnik@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vpn-slice: fix propagated dependencies on darwin
Date: Sun, 15 Oct 2023 13:35:02 +0000
Message-ID: <261216.patch.46e4e8ad839b@nixpkgs.nixlore.dev>
In-Reply-To: <261216@nixpkgs.nixlore.dev>
References: <261216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261216/commits/46e4e8ad839bfe5ef520a66d4e5665a546c5169e
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vpn-slice has different requirements for externally available
commands depending on the os:

> Supported OSes:
>   - Linux kernel 3.x+ with iproute2 and iptables utilities (used for all routing setup)
>   - macOS 10.x with BSD route
---
 pkgs/tools/networking/vpn-slice/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
index 2bcb526b8670..3fcc0787b184 100644
--- a/pkgs/tools/networking/vpn-slice/default.nix
+++ b/pkgs/tools/networking/vpn-slice/default.nix
@@ -1,10 +1,12 @@
 { lib
+, stdenv
 , buildPythonApplication
 , nix-update-script
 , python3Packages
 , fetchFromGitHub
 , iproute2
 , iptables
+, unixtools
 }:
 
 buildPythonApplication rec {
@@ -18,10 +20,13 @@ buildPythonApplication rec {
     sha256 = "sha256-T6VULLNRLWO4OcAsuTmhty6H4EhinyxQSg0dfv2DUJs=";
   };
 
-  propagatedBuildInputs = with python3Packages; [ setproctitle dnspython ] ++ [
-    iproute2
-    iptables
-  ];
+  propagatedBuildInputs = with python3Packages; [ setproctitle dnspython ]
+    ++ lib.optionals stdenv.isLinux [
+      iproute2
+      iptables
+    ] ++ lib.optionals stdenv.isDarwin [
+      unixtools.route
+    ];
 
   doCheck = false;
 
