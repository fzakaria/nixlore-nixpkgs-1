From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd/initrd: add needed upstreamWants
Date: Sat, 24 Feb 2024 20:28:11 +0000
Message-ID: <291226.patch.bbe38f83c004@nixpkgs.nixlore.dev>
In-Reply-To: <291226@nixpkgs.nixlore.dev>
References: <291226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291226/commits/bbe38f83c0046032a3f64c5f7f74a4d2d0c87515
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These wants are needed for systemd-repart and systemd-bsod.
---
 nixos/modules/system/boot/systemd/initrd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 9641921fc795..6e8e512d127b 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -76,6 +76,8 @@ let
 
   upstreamWants = [
     "sysinit.target.wants"
+    "initrd-root-fs.target.wants"
+    "initrd.target.wants"
   ];
 
   enabledUpstreamUnits = filter (n: ! elem n cfg.suppressedUnits) upstreamUnits;
