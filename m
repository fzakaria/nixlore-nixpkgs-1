From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-hypervisor: skip more tests that rely on KVM
Date: Sun, 15 Dec 2024 09:14:58 +0000
Message-ID: <365319.patch.184f005c9b10@nixpkgs.nixlore.dev>
In-Reply-To: <365319@nixpkgs.nixlore.dev>
References: <365319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365319/commits/184f005c9b10216946e7904128a7518bcd7df438
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builders may not have KVM.  We were already trying to do this by
skipping the vmm tests, but the hypervisor tests also rely on KVM.
---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index a7a0c60737c0..8c4feed3207c 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -36,6 +36,8 @@ rustPlatform.buildRustPackage rec {
     "--bins"
     "--lib" # Integration tests require root.
     "--exclude"
+    "hypervisor" # /dev/kvm
+    "--exclude"
     "net_util" # /dev/net/tun
     "--exclude"
     "vmm" # /dev/kvm
