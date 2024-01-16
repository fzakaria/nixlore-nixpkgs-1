From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: apply patches for recently disclosed vulnerabilities
Date: Tue, 16 Jan 2024 22:04:05 +0000
Message-ID: <281405.patch.d221523a3e4a@nixpkgs.nixlore.dev>
In-Reply-To: <281405@nixpkgs.nixlore.dev>
References: <281405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281405/commits/d221523a3e4a5b5ccaf469b6b092c6a926dbad55
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply patches for CVE-2023-45229, CVE-2023-45230, CVE-2023-45231, CVE-2023-45232, CVE-2023-45233, CVE-2023-45234, CVE-2023-45235 and
CVE-2022-36764.

https://github.com/tianocore/edk2/security/advisories/GHSA-hc6x-cw6p-gj7h
https://blog.quarkslab.com/pixiefail-nine-vulnerabilities-in-tianocores-edk-ii-ipv6-network-stack.html
https://github.com/tianocore/edk2/security/advisories/GHSA-4hcq-p8q8-hj8j
---
 pkgs/development/compilers/edk2/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index 70afb8ba714b..15f2a50ef839 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -2,6 +2,7 @@
 , clangStdenv
 , fetchFromGitHub
 , fetchpatch
+, fetchurl
 , runCommand
 , libuuid
 , python3
@@ -41,6 +42,19 @@ edk2 = stdenv.mkDerivation rec {
       url = "https://src.fedoraproject.org/rpms/edk2/raw/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/0021-Tweak-the-tools_def-to-support-cross-compiling.patch";
       hash = "sha256-E1/fiFNVx0aB1kOej2DJ2DlBIs9tAAcxoedym2Zhjxw=";
     })
+    (fetchurl { # Patch format does not play well with fetchpatch, it should be fine this is a static attachment in a ticket
+      name = "CVE-2023-45229_CVE-2023-45230_CVE-2023-45231_CVE-2023-45232_CVE-2023-45233_CVE-2023-45234_CVE-2023-45235.patch";
+      url = "https://bugzilla.tianocore.org/attachment.cgi?id=1457";
+      hash = "sha256-CF41lbjnXbq/6DxMW6q1qcLJ8WAs+U0Rjci+jRwJYYY=";
+    })
+    (fetchpatch {
+      name = "CVE-2022-36764.patch";
+      url = "https://bugzilla.tianocore.org/attachment.cgi?id=1436";
+      hash = "sha256-czku8DgElisDv6minI67nNt6BS+vH6txslZdqiGaQR4=";
+      excludes = [
+        "SecurityPkg/Test/SecurityPkgHostTest.dsc"
+      ];
+    })
   ];
 
   srcWithVendoring = fetchFromGitHub {
