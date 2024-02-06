From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/appliance-repart-image: refactor systemd-boot
Date: Tue, 06 Feb 2024 07:59:53 +0000
Message-ID: <286691.patch.5c0f90e4d433@nixpkgs.nixlore.dev>
In-Reply-To: <286691@nixpkgs.nixlore.dev>
References: <286691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286691/commits/5c0f90e4d4332ee412a69dd5f08a61ddf617cdd8
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/appliance-repart-image.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/appliance-repart-image.nix b/nixos/tests/appliance-repart-image.nix
index 861369b9f3ca..8d2319704949 100644
--- a/nixos/tests/appliance-repart-image.nix
+++ b/nixos/tests/appliance-repart-image.nix
@@ -50,9 +50,6 @@ in
             in
             {
               "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
-                "${pkgs.systemd}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
-
-              "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
                 "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
             };
           repartConfig = {
@@ -106,6 +103,6 @@ in
     assert 'IMAGE_VERSION="${imageVersion}"' in os_release
 
     bootctl_status = machine.succeed("bootctl status")
-    assert "Boot Loader Specification Type #2 (.efi)" in bootctl_status
+    assert "Stub: systemd-stub" in bootctl_status
   '';
 }
