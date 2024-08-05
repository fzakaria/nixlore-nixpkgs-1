From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] We want the ISO built to be available to users of the workflow execution system once the workflow has completed.
Date: Mon, 05 Aug 2024 04:06:19 +0000
Message-ID: <332392.patch.4c30674912fc@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/4c30674912fce52989d8806ed084a70a31cada56
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/xnodeos-build-iso.yml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.github/workflows/xnodeos-build-iso.yml b/.github/workflows/xnodeos-build-iso.yml
index c60830304a9d..ea1948dec78a 100644
--- a/.github/workflows/xnodeos-build-iso.yml
+++ b/.github/workflows/xnodeos-build-iso.yml
@@ -18,3 +18,8 @@ jobs:
         with:
           nix_path: nixpkgs=channel:nixos-unstable
       - run: make iso
+      - name: Archive ISO Image as Build Artifact
+        uses: actions/upload-artifact@v4
+        with:
+          name: XnodeOS-x86_64.iso
+          path: result/iso/nixos.iso
