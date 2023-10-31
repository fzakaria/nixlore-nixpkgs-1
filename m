From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] open-vm-tools: Fix CVE-2023-34059
Date: Tue, 31 Oct 2023 15:14:08 +0000
Message-ID: <264603.patch.c873b918f2af@nixpkgs.nixlore.dev>
In-Reply-To: <264603@nixpkgs.nixlore.dev>
References: <264603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264603/commits/c873b918f2af2c30691de4c9da1ce0fe25ecddf6
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vmware/open-vm-tools/blob/CVE-2023-34059.patch/README.md
---
 pkgs/applications/virtualization/open-vm-tools/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
index 102d0bffc89c..66470cd70077 100644
--- a/pkgs/applications/virtualization/open-vm-tools/default.nix
+++ b/pkgs/applications/virtualization/open-vm-tools/default.nix
@@ -98,6 +98,13 @@ stdenv.mkDerivation rec {
       hash = "sha256-KC99LzGcWTXUhtOLQ6UbqxGJ+0Uj4QLWyuRYeGle3a4=";
       stripLen = 1;
     })
+
+    (fetchpatch {
+      name = "CVE-2023-34059";
+      url = "https://raw.githubusercontent.com/vmware/open-vm-tools/CVE-2023-34059.patch/CVE-2023-34059.patch";
+      hash = "sha256-RMQh1DyVdNlHbhUb9oGGUX0a2r6fUWN5urr0HlMlm2c=";
+      stripLen = 1;
+    })
   ];
 
   postPatch = ''
