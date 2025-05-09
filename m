From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.zram-generator: fix test
Date: Fri, 09 May 2025 11:13:32 +0000
Message-ID: <405542.patch.a40156de6b84@nixpkgs.nixlore.dev>
In-Reply-To: <405542@nixpkgs.nixlore.dev>
References: <405542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405542/commits/a40156de6b84f43a59e7db437eca2216637cd4f1
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zram-generator.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/zram-generator.nix b/nixos/tests/zram-generator.nix
index 46414efee4b3..5f6432a78857 100644
--- a/nixos/tests/zram-generator.nix
+++ b/nixos/tests/zram-generator.nix
@@ -38,9 +38,9 @@
     machine.wait_for_unit("systemd-zram-setup@zram0.service")
     machine.wait_for_unit("systemd-zram-setup@zram1.service")
     zram = machine.succeed("zramctl --noheadings --raw")
-    swap = machine.succeed("swapon --show --noheadings")
+    swap = machine.succeed("swapon --show --noheadings --raw")
     for i in range(2):
         assert f"/dev/zram{i} lz4 10M" in zram
-        assert f"/dev/zram{i} partition  10M" in swap
+        assert f"/dev/zram{i} partition 10M" in swap
   '';
 }
