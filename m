From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: switch to seabios-qemu, use absolute path to firmware
Date: Sun, 29 Sep 2024 16:45:36 +0000
Message-ID: <345324.patch.d175e8881769@nixpkgs.nixlore.dev>
In-Reply-To: <345324@nixpkgs.nixlore.dev>
References: <345324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345324/commits/d175e8881769629fde11bf988fbc84e54596f962
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: #342692
Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/build-support/xen/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/xen/default.nix b/pkgs/build-support/xen/default.nix
index 6dc8e38d9295..9964f0386f6e 100644
--- a/pkgs/build-support/xen/default.nix
+++ b/pkgs/build-support/xen/default.nix
@@ -30,7 +30,8 @@
   zstd,
 
   # Optional Components
-  seabios,
+  seabios-qemu,
+  systemSeaBIOS ? seabios-qemu,
   OVMF,
   ipxe,
   checkpolicy,
@@ -261,7 +262,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-systemd"
     "--disable-qemu-traditional"
     "--with-system-qemu"
-    (if withSeaBIOS then "--with-system-seabios=${seabios}/share/seabios" else "--disable-seabios")
+    (if withSeaBIOS then "--with-system-seabios=${systemSeaBIOS.firmware}" else "--disable-seabios")
     (if withOVMF then "--with-system-ovmf=${OVMF.firmware}" else "--disable-ovmf")
     (if withIPXE then "--with-system-ipxe=${ipxe}" else "--disable-ipxe")
     (enableFeature withFlask "xsmpolicy")
