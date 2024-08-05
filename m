From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] Use full path to server hosting directory because chroot config on server will not work with action implementation.
Date: Mon, 05 Aug 2024 04:07:46 +0000
Message-ID: <332392.patch.741c880fc14b@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/741c880fc14b37a614e94a4f4de7ff6e30040fa1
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
index fba85818a1e1..b8e8e8269e02 100644
--- a/.github/workflows/xnodeos-build-iso.yml
+++ b/.github/workflows/xnodeos-build-iso.yml
@@ -30,7 +30,7 @@ jobs:
           username: opnm
           key: ${{secrets.BOOT_OPNM_SH_DEPLOY_KEY}}
           source: result/iso/nixos.iso
-          target: /public/${{GITHUB_REF_NAME}}/iso
+          target: /mnt/boot-opnm-sh/public/${{GITHUB_REF_NAME}}/iso
           strip_components: 2
           tar_dereference: true
           overwrite: true
diff --git a/.github/workflows/xnodeos-build-kexec.yml b/.github/workflows/xnodeos-build-kexec.yml
index f22229d291f3..7a55f761a0e9 100644
--- a/.github/workflows/xnodeos-build-kexec.yml
+++ b/.github/workflows/xnodeos-build-kexec.yml
@@ -31,7 +31,7 @@ jobs:
           username: opnm
           key: ${{secrets.BOOT_OPNM_SH_DEPLOY_KEY}}
           source: result/tarball/nixos-system-x86_64-linux.tar.xz
-          target: /public/latest/${{GITHUB_REF_NAME}}/kexec
+          target: /mnt/boot-opnm-sh/public/latest/${{GITHUB_REF_NAME}}/kexec
           strip_components: 2
           tar_dereference: true
           overwrite: true
diff --git a/.github/workflows/xnodeos-build-netboot.yml b/.github/workflows/xnodeos-build-netboot.yml
index 8f8339ebce66..946e52fe1e3a 100644
--- a/.github/workflows/xnodeos-build-netboot.yml
+++ b/.github/workflows/xnodeos-build-netboot.yml
@@ -41,7 +41,7 @@ jobs:
           username: opnm
           key: ${{secrets.BOOT_OPNM_SH_DEPLOY_KEY}}
           source: "result/ipxe,result/kernel,result/initrd"
-          target: /public/latest/${{GITHUB_REF_NAME}}/netboot
+          target: /mnt/boot-opnm-sh/public/latest/${{GITHUB_REF_NAME}}/netboot
           strip_components: 1
           tar_dereference: true
           overwrite: true
