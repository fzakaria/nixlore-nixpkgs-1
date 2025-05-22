From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.limine: change to secureboot (not camel case)
Date: Thu, 22 May 2025 17:48:18 +0000
Message-ID: <409834.patch.4ff97d87ebaa@nixpkgs.nixlore.dev>
In-Reply-To: <409834@nixpkgs.nixlore.dev>
References: <409834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409834/commits/4ff97d87ebaa07b270f7eb298277698d25cdbcb6
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just for testing, this test has been failing on Gihub action
with a qemu assertion failure, not sure why

https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/15192229792

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 nixos/tests/limine/default.nix     | 2 +-
 nixos/tests/limine/secure-boot.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/limine/default.nix b/nixos/tests/limine/default.nix
index dad761b1f882..51f06e369206 100644
--- a/nixos/tests/limine/default.nix
+++ b/nixos/tests/limine/default.nix
@@ -4,7 +4,7 @@
 }:
 {
   checksum = runTest ./checksum.nix;
-  secureBoot = runTest ./secure-boot.nix;
+  secureboot = runTest ./secure-boot.nix;
   specialisations = runTest ./specialisations.nix;
   uefi = runTest ./uefi.nix;
 }
diff --git a/nixos/tests/limine/secure-boot.nix b/nixos/tests/limine/secure-boot.nix
index 9f7969e626a0..e1e9231a4f1c 100644
--- a/nixos/tests/limine/secure-boot.nix
+++ b/nixos/tests/limine/secure-boot.nix
@@ -1,6 +1,6 @@
 { lib, ... }:
 {
-  name = "secureBoot";
+  name = "secureboot";
   meta.maintainers = with lib.maintainers; [
     programmerlexi
   ];
