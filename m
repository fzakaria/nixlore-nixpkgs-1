From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] We need to be able to access the latest dev and main branch builds via the web for netboot
Date: Mon, 05 Aug 2024 04:07:42 +0000
Message-ID: <332392.patch.bc96e702a76a@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/bc96e702a76a82bf2a7972e4b08e282336a49ca3
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/xnodeos-build-iso.yml     | 9 +++++++++
 .github/workflows/xnodeos-build-kexec.yml   | 9 +++++++++
 .github/workflows/xnodeos-build-netboot.yml | 9 +++++++++
 3 files changed, 27 insertions(+)

diff --git a/.github/workflows/xnodeos-build-iso.yml b/.github/workflows/xnodeos-build-iso.yml
index ea1948dec78a..24841a274db2 100644
--- a/.github/workflows/xnodeos-build-iso.yml
+++ b/.github/workflows/xnodeos-build-iso.yml
@@ -23,3 +23,12 @@ jobs:
         with:
           name: XnodeOS-x86_64.iso
           path: result/iso/nixos.iso
+      - name: Upload Result to boot.opnm.sh
+        uses: appleboy/scp-action@v0.1.7
+        with:
+          host: boot.opnm.sh
+          username: opnm
+          key: ${{secrets.BOOT_OPNM_SH_DEPLOY_KEY}}
+          source: result/iso/nixos.iso
+          target: /public/${{GITHUB_REF_NAME}}/iso
+          strip_components: 2
diff --git a/.github/workflows/xnodeos-build-kexec.yml b/.github/workflows/xnodeos-build-kexec.yml
index d62362eac0ca..7021d7bd2d20 100644
--- a/.github/workflows/xnodeos-build-kexec.yml
+++ b/.github/workflows/xnodeos-build-kexec.yml
@@ -24,3 +24,12 @@ jobs:
         with:
           name: xnodeos-kexec-system-x86_64-linux.tar.xz
           path: result/tarball/nixos-system-x86_64-linux.tar.xz
+      - name: Upload Result to boot.opnm.sh
+        uses: appleboy/scp-action@v0.1.7
+        with:
+          host: boot.opnm.sh
+          username: opnm
+          key: ${{secrets.BOOT_OPNM_SH_DEPLOY_KEY}}
+          source: result/tarball/nixos-system-x86_64-linux.tar.xz
+          target: /public/latest/${{GITHUB_REF_NAME}}/kexec
+          strip_components: 2
diff --git a/.github/workflows/xnodeos-build-netboot.yml b/.github/workflows/xnodeos-build-netboot.yml
index 8feb9c8f3673..cd2f56a21567 100644
--- a/.github/workflows/xnodeos-build-netboot.yml
+++ b/.github/workflows/xnodeos-build-netboot.yml
@@ -34,3 +34,12 @@ jobs:
         with:
           name: initrd
           path: result/initrd
+      - name: Upload Result to boot.opnm.sh
+        uses: appleboy/scp-action@v0.1.7
+        with:
+          host: boot.opnm.sh
+          username: opnm
+          key: ${{secrets.BOOT_OPNM_SH_DEPLOY_KEY}}
+          source: "result/ipxe,result/kernel,result/initrd"
+          target: /public/latest/${{GITHUB_REF_NAME}}/netboot
+          strip_components: 1
