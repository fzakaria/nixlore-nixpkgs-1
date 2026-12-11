From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] bcachefs-tools: fix riscv64-linux build
Date: Fri, 11 Dec 2026 15:52:50 +0000
Message-ID: <600860.patch.acc1df247612@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/acc1df247612d3b7b3502b6052897fc90b2aec5a
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index ca3d72ea421f..81dfb227985b 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -53,6 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/koverstreet/bcachefs-tools/commit/81ccf018e0d863447d43362e63a9be96eff081a3.diff";
       hash = "sha256-82/jWfLM0weBExWD9gcM9lMbMJ3gtkitBkcN20zlRrc=";
     })
+    # Fix build on riscv64
+    (fetchpatch {
+      url = "https://github.com/koverstreet/bcachefs-tools/commit/d19234c43081b1a2fa6d3a730d378645dff65b8d.diff";
+      hash = "sha256-n/ywzcV0JQiYiGvyynMXVn5p/u34yoHPY4iS5M0g35M=";
+    })
   ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
