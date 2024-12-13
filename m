From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] Add nixie-clock package
Date: Fri, 13 Dec 2024 17:37:39 +0000
Message-ID: <364975.patch.c87bb114e909@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/c87bb114e90984ec834452466fbbb786752cb678
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A cli inside nixie-tubes
---
 pkgs/by-name/ni/nixie-clock/package.nix | 26 +++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixie-clock/package.nix

diff --git a/pkgs/by-name/ni/nixie-clock/package.nix b/pkgs/by-name/ni/nixie-clock/package.nix
new file mode 100644
index 000000000000..049ae73ef9d2
--- /dev/null
+++ b/pkgs/by-name/ni/nixie-clock/package.nix
@@ -0,0 +1,26 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}: let
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "nixieClock";
+    rev = "e6bde15c65b28da6318877bf0899aad915655b15";
+    sha256 = "sha256-Lj98eghrucupnzdkMjGCPtGWO8NQ5ipQymsYUAl+XRU=";
+  };
+in
+  rustPlatform.buildRustPackage {
+    name = "nixie-clock";
+    version = "1.0.0";
+    inherit src;
+
+    cargoLock.lockFile = "${src}/Cargo.lock";
+
+    meta = with lib; {
+      description = "A commandline clock inside nixie tubes";
+      homepage = "https://github.com/NewDawn0/nixie-clock";
+      maintainers = with maintainers; [NewDawn0];
+      license = licenses.mit;
+    };
+  }
