From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu_xen: don't install broken `qemu-kvm` symlink
Date: Mon, 24 Feb 2025 22:27:40 +0000
Message-ID: <384874.patch.a7169f5ed880@nixpkgs.nixlore.dev>
In-Reply-To: <384874@nixpkgs.nixlore.dev>
References: <384874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384874/commits/a7169f5ed8807166c6fe946eb061ea1d97f95d08
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `qemu_xen` fails the build in` master` as https://hydra.nixos.org/build/290771080:

    rewriting symlink /nix/store/2vnikhbabk1nvmfyyfmcd9addbds5gwz-qemu-xen-9.2.0/bin/qemu-kvm to be relative to /nix/store/2vnikhbabk1nvmfyyfmcd9addbds5gwz-qemu-xen-9.2.0
    ERROR: noBrokenSymlinks: the symlink /nix/store/2vnikhbabk1nvmfyyfmcd9addbds5gwz-qemu-xen-9.2.0/bin/qemu-kvm points to a missing target: /nix/store/2vnikhbabk1nvmfyyfmcd9addbds5gwz-qemu-xen-9.2.0/bin/qemu-system-x86_64
    ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
---
 pkgs/applications/virtualization/qemu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 63675696b3b3..fb87e95a9535 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -269,7 +269,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
-  postInstall = lib.optionalString (!minimal) ''
+  postInstall = lib.optionalString (!minimal && !xenSupport) ''
     ln -s $out/bin/qemu-system-${stdenv.hostPlatform.qemuArch} $out/bin/qemu-kvm
   '';
 
