From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-vm-tools: Address CVE-2023-34058
Date: Fri, 27 Oct 2023 17:23:40 +0000
Message-ID: <263819.patch.51b65f5c850b@nixpkgs.nixlore.dev>
In-Reply-To: <263819@nixpkgs.nixlore.dev>
References: <263819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263819/commits/51b65f5c850ba8d3576ffc8125ae3cfaa27c64b8
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vmware/open-vm-tools/blob/CVE-2023-34058.patch/README.md
---
 .../virtualization/open-vm-tools/default.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index 078c786ae23e..856df79c4a03 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , lib
+, fetchpatch
 , fetchFromGitHub
 , makeWrapper
 , autoreconfHook
@@ -90,6 +91,16 @@ stdenv.mkDerivation (finalAttrs: {
     libXtst
   ];
 
+  patches = [
+    # Remove after 12.3.0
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
