From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixosTests.systemd-repart: don't access attributes from deprecated module argument
Date: Sun, 17 Nov 2024 21:59:50 +0000
Message-ID: <356818.patch.14add2bd69ec@nixpkgs.nixlore.dev>
In-Reply-To: <356818@nixpkgs.nixlore.dev>
References: <356818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356818/commits/14add2bd69ecd41099e248c54aaad1d6baff0e1d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-repart.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-repart.nix b/nixos/tests/systemd-repart.nix
index 871c66d5350e..d16783444c71 100644
--- a/nixos/tests/systemd-repart.nix
+++ b/nixos/tests/systemd-repart.nix
@@ -22,7 +22,7 @@ let
     shutil.copyfile("${machine.system.build.diskImage}/nixos.img", tmp_disk_image.name)
 
     subprocess.run([
-      "${machine.config.virtualisation.qemu.package}/bin/qemu-img",
+      "${machine.virtualisation.qemu.package}/bin/qemu-img",
       "resize",
       "-f",
       "raw",
