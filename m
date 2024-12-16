From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-hypervisor: skip more tests that rely on KVM
Date: Mon, 16 Dec 2024 14:32:29 +0000
Message-ID: <365617.patch.73968cf7a704@nixpkgs.nixlore.dev>
In-Reply-To: <365617@nixpkgs.nixlore.dev>
References: <365617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365617/commits/73968cf7a7045241f2c7d232e8b1dadb36145380
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builders may not have KVM.  We were already trying to do this by
skipping the vmm tests, but the hypervisor tests also rely on KVM.

(cherry picked from commit 184f005c9b10216946e7904128a7518bcd7df438)
---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 1a2bf3765aae..cc0a70b054db 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -45,6 +45,8 @@ rustPlatform.buildRustPackage rec {
     "--bins"
     "--lib" # Integration tests require root.
     "--exclude"
+    "hypervisor" # /dev/kvm
+    "--exclude"
     "net_util" # /dev/net/tun
     "--exclude"
     "vmm" # /dev/kvm
