From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-vm: fix case-hack appearing in store image
Date: Thu, 10 Oct 2024 01:55:33 +0000
Message-ID: <347636.patch.b2e9cc616735@nixpkgs.nixlore.dev>
In-Reply-To: <347636@nixpkgs.nixlore.dev>
References: <347636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347636/commits/b2e9cc6167358731e0987293673b2a8ff0f7f892
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/qemu-vm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index edefb4c227f0..c6084e559096 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -141,6 +141,7 @@ let
           --absolute-names \
           --verbatim-files-from \
           --transform 'flags=rSh;s|/nix/store/||' \
+          --transform 'flags=rSh;s|~nix~case~hack~[[:digit:]]\+||g' \
           --files-from ${hostPkgs.closureInfo { rootPaths = [ config.system.build.toplevel regInfo ]; }}/store-paths \
           | ${hostPkgs.erofs-utils}/bin/mkfs.erofs \
             --quiet \
