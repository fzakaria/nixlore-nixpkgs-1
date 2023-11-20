From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] open-vm-tools: Fix CVE-2023-34059 (#264603)
Date: Mon, 20 Nov 2023 09:26:36 +0000
Message-ID: <268676.patch.9eb24edd6a00@nixpkgs.nixlore.dev>
In-Reply-To: <268676@nixpkgs.nixlore.dev>
References: <268676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268676/commits/9eb24edd6a0027fed010ccfe300a9734d029983c
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vmware/open-vm-tools/blob/CVE-2023-34059.patch/README.md
---
 pkgs/applications/virtualization/open-vm-tools/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index 102d0bffc89c..d1e701247588 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -98,6 +98,13 @@ stdenv.mkDerivation rec {
       hash = "sha256-KC99LzGcWTXUhtOLQ6UbqxGJ+0Uj4QLWyuRYeGle3a4=";
       stripLen = 1;
     })
+
+    (fetchpatch {
+      name = "CVE-2023-34059.patch";
+      url = "https://raw.githubusercontent.com/vmware/open-vm-tools/CVE-2023-34059.patch/CVE-2023-34059.patch";
+      hash = "sha256-RMQh1DyVdNlHbhUb9oGGUX0a2r6fUWN5urr0HlMlm2c=";
+      stripLen = 1;
+    })
   ];
 
   postPatch = ''
