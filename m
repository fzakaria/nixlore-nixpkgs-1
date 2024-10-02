From: "Raroh73" <96078496+Raroh73@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] xone: fix kernel 6.11 compatibility
Date: Wed, 02 Oct 2024 14:12:50 +0000
Message-ID: <345933.patch.c34f195b67b3@nixpkgs.nixlore.dev>
In-Reply-To: <345933@nixpkgs.nixlore.dev>
References: <345933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345933/commits/c34f195b67b3601c465d46b8ef5185adcec0b62d
X-GitHub-Login: BlankParticle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff4117b690cc2e8ad6cc2a1f0b82b302db9c0d50)
---
 pkgs/os-specific/linux/xone/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index 92a10878a36a..7508a35a8ff7 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -11,6 +11,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-srAEw1ai5KT0rmVUL3Dut9R2mNb00AAZVCcINikh2sM=";
   };
 
+  patches = [
+    # Fix build on kernel 6.11
+    # https://github.com/medusalix/xone/pull/48
+    (fetchpatch {
+      name = "kernel-6.11.patch";
+      url = "https://github.com/medusalix/xone/commit/28df566c38e0ee500fd5f74643fc35f21a4ff696.patch";
+      hash = "sha256-X14oZmxqqZJoBZxPXGZ9R8BAugx/hkSOgXlGwR5QCm8=";
+    })
+  ];
+
   setSourceRoot = ''
     export sourceRoot=$(pwd)/${finalAttrs.src.name}
   '';
