From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onboard: patch custom bool redefinition
Date: Wed, 18 Jun 2025 14:15:10 +0000
Message-ID: <417863.patch.2ab1319135b3@nixpkgs.nixlore.dev>
In-Reply-To: <417863@nixpkgs.nixlore.dev>
References: <417863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417863/commits/2ab1319135b33a260382aaa0fb1af36ae64b2da6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/300403196/nixlog/1/tail

Perhaps we should also look at phasing out this package and/or
https://github.com/dr-ni/onboard
---
 pkgs/by-name/on/onboard/bool.patch  | 10 ++++++++++
 pkgs/by-name/on/onboard/package.nix |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/on/onboard/bool.patch

diff --git a/pkgs/by-name/on/onboard/bool.patch b/pkgs/by-name/on/onboard/bool.patch
new file mode 100644
index 000000000000..21fa96325b5c
--- /dev/null
+++ b/pkgs/by-name/on/onboard/bool.patch
@@ -0,0 +1,10 @@
+Author: @vcunat
+
+    Don't redefine bool and use the standard one instead.
+
+--- a/Onboard/osk/osk_module.h
++++ b/Onboard/osk/osk_module.h
+@@ -28 +28 @@
+-typedef enum { false, true } bool;
++#include <stdbool.h>
+
diff --git a/pkgs/by-name/on/onboard/package.nix b/pkgs/by-name/on/onboard/package.nix
index 7a2e35306d84..804c89170235 100644
--- a/pkgs/by-name/on/onboard/package.nix
+++ b/pkgs/by-name/on/onboard/package.nix
@@ -72,6 +72,8 @@ python3.pkgs.buildPythonApplication rec {
       url = "https://github.com/void-linux/void-packages/raw/9ef46bf26ac5acc1af5809f11c97b19c5e2233ed/srcpkgs/onboard/patches/fix-brokenformat.patch";
       hash = "sha256-r9mvJNWpPR1gsayuSSLpzIuafEKqtADYklre0Ju+KOM=";
     })
+
+    ./bool.patch
   ];
 
   nativeBuildInputs = [
