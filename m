From: "Hongbo" <hehongbo@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Tue, 17 Dec 2024 12:37:24 +0000
Message-ID: <365890.patch.70741d83804d@nixpkgs.nixlore.dev>
In-Reply-To: <365890@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890/commits/70741d83804d784297a6bfb2de35fd10d319c381
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As upstreamed to Xen Project via `f6281291704aa356489f4bd927cc7348a920bd01`.

Signed-off-by: Hongbo <hehongbo@mail.com>
---
 pkgs/by-name/xe/xen/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index cc472848e0e5..152ecf6fdd5b 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -186,6 +186,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     (replaceVars ./0002-scripts-external-executable-calls.patch scriptDeps)
 
+    # patch `libxl` to search for `qemu-system-i386` properly. (Before 4.21)
+    (fetchpatch {
+      url = "https://github.com/xen-project/xen/commit/f6281291704aa356489f4bd927cc7348a920bd01.diff?full_index=1";
+      hash = "sha256-LH+68kxH/gxdyh45kYCPxKwk+9cztLrScpC2pCNQV2M=";
+    })
+
     # XSA 472
     (fetchpatch {
       url = "https://xenbits.xen.org/xsa/xsa472-1.patch";
