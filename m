From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] Nix store results of build are all symlinks and result needs to be plain files. Overwrite is required to replace symbolic main/dev references at same filenames.
Date: Mon, 05 Aug 2024 04:07:43 +0000
Message-ID: <332392.patch.d202c25d8d26@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/d202c25d8d261e0f055b4111babdfc7eff547a1d
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/xnodeos-build-iso.yml     | 2 ++
 .github/workflows/xnodeos-build-kexec.yml   | 2 ++
 .github/workflows/xnodeos-build-netboot.yml | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/.github/workflows/xnodeos-build-iso.yml b/.github/workflows/xnodeos-build-iso.yml
index 24841a274db2..fba85818a1e1 100644
--- a/.github/workflows/xnodeos-build-iso.yml
+++ b/.github/workflows/xnodeos-build-iso.yml
@@ -32,3 +32,5 @@ jobs:
           source: result/iso/nixos.iso
           target: /public/${{GITHUB_REF_NAME}}/iso
           strip_components: 2
+          tar_dereference: true
+          overwrite: true
diff --git a/.github/workflows/xnodeos-build-kexec.yml b/.github/workflows/xnodeos-build-kexec.yml
index 7021d7bd2d20..f22229d291f3 100644
--- a/.github/workflows/xnodeos-build-kexec.yml
+++ b/.github/workflows/xnodeos-build-kexec.yml
@@ -33,3 +33,5 @@ jobs:
           source: result/tarball/nixos-system-x86_64-linux.tar.xz
           target: /public/latest/${{GITHUB_REF_NAME}}/kexec
           strip_components: 2
+          tar_dereference: true
+          overwrite: true
diff --git a/.github/workflows/xnodeos-build-netboot.yml b/.github/workflows/xnodeos-build-netboot.yml
index cd2f56a21567..8f8339ebce66 100644
--- a/.github/workflows/xnodeos-build-netboot.yml
+++ b/.github/workflows/xnodeos-build-netboot.yml
@@ -43,3 +43,5 @@ jobs:
           source: "result/ipxe,result/kernel,result/initrd"
           target: /public/latest/${{GITHUB_REF_NAME}}/netboot
           strip_components: 1
+          tar_dereference: true
+          overwrite: true
