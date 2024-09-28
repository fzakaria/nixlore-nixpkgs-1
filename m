From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: fix seabios path
Date: Sat, 28 Sep 2024 19:57:31 +0000
Message-ID: <345172.patch.e45881f384c7@nixpkgs.nixlore.dev>
In-Reply-To: <345172@nixpkgs.nixlore.dev>
References: <345172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345172/commits/e45881f384c70df9a6a44a3adbd420316240d072
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/xen/generic/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index 250e5a41bfc1..4ce0156acbdf 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -40,6 +40,7 @@ versionDefinition:
   withInternalSeaBIOS ? true,
   withSeaBIOS ? !withInternalSeaBIOS,
   seabios,
+  seabiosBinary ? "Csm16.bin",
 
   withInternalOVMF ? true,
   withOVMF ? !withInternalOVMF,
@@ -390,7 +391,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.lists.optional (!withInternalQEMU) "--with-system-qemu"
 
-    ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios}/share/seabios"
+    ++ lib.lists.optional withSeaBIOS "--with-system-seabios=${seabios}/share/seabios/${seabiosBinary}"
     ++ lib.lists.optional (!withInternalSeaBIOS && !withSeaBIOS) "--disable-seabios"
 
     ++ lib.lists.optional withOVMF "--with-system-ovmf=${OVMF.firmware}"
