From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] Permit passing in extra kernel parameters at runtime to support admin service configuration interface, for example.
Date: Mon, 05 Aug 2024 04:07:35 +0000
Message-ID: <332392.patch.860fcf4d1c89@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/860fcf4d1c896e43570fb2c204e7f4c10ebba1ff
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 systems/custom-formats/kexec.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/systems/custom-formats/kexec.nix b/systems/custom-formats/kexec.nix
index 36452e156028..fe77f47b5ec9 100644
--- a/systems/custom-formats/kexec.nix
+++ b/systems/custom-formats/kexec.nix
@@ -28,7 +28,7 @@ in {
         export PATH=${pkgs.kexectools}/bin:${pkgs.cpio}/bin:$PATH
         set -x
         set -e
-        kexec -l ${image}/kernel --initrd=${image}/initrd --append="init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams}"
+        kexec -l ${image}/kernel --initrd=${image}/initrd --append="init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams} ''$@"
         kexec -e
         '';
     };
