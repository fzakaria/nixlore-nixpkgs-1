From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] Context names must be used instead of envrionment variables as that's what's expected by the GitHub Workflow Schema
Date: Mon, 05 Aug 2024 04:07:48 +0000
Message-ID: <332392.patch.f99b19d95bbb@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/f99b19d95bbb88d8172713386b3dee52d745fb5f
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/xnodeos-build-iso.yml     | 2 +-
 .github/workflows/xnodeos-build-kexec.yml   | 2 +-
 .github/workflows/xnodeos-build-netboot.yml | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/xnodeos-build-iso.yml b/.github/workflows/xnodeos-build-iso.yml
index b8e8e8269e02..09b119cc6306 100644
--- a/.github/workflows/xnodeos-build-iso.yml
+++ b/.github/workflows/xnodeos-build-iso.yml
@@ -30,7 +30,7 @@ jobs:
           username: opnm
           key: ${{secrets.BOOT_OPNM_SH_DEPLOY_KEY}}
           source: result/iso/nixos.iso
-          target: /mnt/boot-opnm-sh/public/${{GITHUB_REF_NAME}}/iso
+          target: /mnt/boot-opnm-sh/public/${{github.ref_name}}/iso
           strip_components: 2
           tar_dereference: true
           overwrite: true
diff --git a/.github/workflows/xnodeos-build-kexec.yml b/.github/workflows/xnodeos-build-kexec.yml
index 7a55f761a0e9..4e31143f67bf 100644
--- a/.github/workflows/xnodeos-build-kexec.yml
+++ b/.github/workflows/xnodeos-build-kexec.yml
@@ -31,7 +31,7 @@ jobs:
           username: opnm
           key: ${{secrets.BOOT_OPNM_SH_DEPLOY_KEY}}
           source: result/tarball/nixos-system-x86_64-linux.tar.xz
-          target: /mnt/boot-opnm-sh/public/latest/${{GITHUB_REF_NAME}}/kexec
+          target: /mnt/boot-opnm-sh/public/latest/${{github.ref_name}}/kexec
           strip_components: 2
           tar_dereference: true
           overwrite: true
diff --git a/.github/workflows/xnodeos-build-netboot.yml b/.github/workflows/xnodeos-build-netboot.yml
index 946e52fe1e3a..173b0e437ff7 100644
--- a/.github/workflows/xnodeos-build-netboot.yml
+++ b/.github/workflows/xnodeos-build-netboot.yml
@@ -41,7 +41,7 @@ jobs:
           username: opnm
           key: ${{secrets.BOOT_OPNM_SH_DEPLOY_KEY}}
           source: "result/ipxe,result/kernel,result/initrd"
-          target: /mnt/boot-opnm-sh/public/latest/${{GITHUB_REF_NAME}}/netboot
+          target: /mnt/boot-opnm-sh/public/latest/${{github.ref_name}}/netboot
           strip_components: 1
           tar_dereference: true
           overwrite: true
