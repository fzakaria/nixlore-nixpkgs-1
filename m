From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-vm-tools: Address CVE-2023-34058
Date: Fri, 27 Oct 2023 19:28:32 +0000
Message-ID: <263838.patch.1b7cd3298d63@nixpkgs.nixlore.dev>
In-Reply-To: <263838@nixpkgs.nixlore.dev>
References: <263838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263838/commits/1b7cd3298d630d336ee53cbb5ef28b2a6bae621b
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vmware/open-vm-tools/blob/CVE-2023-34058.patch/README.md
---
 .../virtualization/open-vm-tools/default.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index f60c9626c553..102d0bffc89c 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , lib
+, fetchpatch
 , fetchFromGitHub
 , makeWrapper
 , autoreconfHook
@@ -90,6 +91,15 @@ stdenv.mkDerivation rec {
     libXtst
   ];
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-34058.patch";
+      url = "https://raw.githubusercontent.com/vmware/open-vm-tools/CVE-2023-34058.patch/CVE-2023-34058.patch";
+      hash = "sha256-KC99LzGcWTXUhtOLQ6UbqxGJ+0Uj4QLWyuRYeGle3a4=";
+      stripLen = 1;
+    })
+  ];
+
   postPatch = ''
     sed -i Makefile.am \
       -e 's,etc/vmware-tools,''${prefix}/etc/vmware-tools,'
