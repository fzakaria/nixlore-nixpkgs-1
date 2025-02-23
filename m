From: "Jade Meskill" <jade.meskill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gasket: fix build with kernel >= 6.13
Date: Sun, 23 Feb 2025 23:01:22 +0000
Message-ID: <384623.patch.6f6a4b7eb111@nixpkgs.nixlore.dev>
In-Reply-To: <384623@nixpkgs.nixlore.dev>
References: <384623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384623/commits/6f6a4b7eb111b102f701fe6d2186a4b1e4ac21d7
X-GitHub-Login: iamruinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/gasket/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/gasket/default.nix b/pkgs/os-specific/linux/gasket/default.nix
index 0be0a18024a1..ed0554b5082e 100644
--- a/pkgs/os-specific/linux/gasket/default.nix
+++ b/pkgs/os-specific/linux/gasket/default.nix
@@ -26,6 +26,13 @@ stdenv.mkDerivation rec {
       url = "https://github.com/google/gasket-driver/commit/4b2a1464f3b619daaf0f6c664c954a42c4b7ce00.patch";
       hash = "sha256-UOoOSEnpUMa4QXWVFpGFxBoF5szXaLEfcWtfKatO5XY=";
     })
+    (fetchpatch2 {
+      # https://github.com/google/gasket-driver/issues/39
+      # https://github.com/google/gasket-driver/pull/40
+      name = "linux-6.13-compat.patch";
+      url = "https://github.com/google/gasket-driver/commit/6fbf8f8f8bcbc0ac9c9bef7a56f495a2c9872652.patch";
+      hash = "sha256-roCo0/ETWuDVtZfbpFbrmy/icNI12A/ozOGQNLTtBUs=";
+    })
   ];
 
   postPatch = ''
