From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: explicitly enable Samba support in QEMU
Date: Mon, 06 Jan 2025 11:50:40 +0000
Message-ID: <371407.patch.55418d875ec9@nixpkgs.nixlore.dev>
In-Reply-To: <371407@nixpkgs.nixlore.dev>
References: <371407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371407/commits/55418d875ec98ecc4448a2b7aaec9cfce63f4042
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's required by quickemu, and we don't want to pull in qemu_full.
---
 pkgs/by-name/qu/quickemu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
index 8865cab28b3f..e57c6a28dbf7 100644
--- a/pkgs/by-name/qu/quickemu/package.nix
+++ b/pkgs/by-name/qu/quickemu/package.nix
@@ -40,7 +40,7 @@ let
       pciutils
       procps
       python3
-      qemu
+      (qemu.override { smbdSupport = true; })
       socat
       swtpm
       util-linux
