From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/tests/lvm2/vdo: only build latest kernel
Date: Thu, 16 May 2024 22:43:00 +0000
Message-ID: <312314.patch.f5fa4e0cc890@nixpkgs.nixlore.dev>
In-Reply-To: <312314@nixpkgs.nixlore.dev>
References: <312314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312314/commits/f5fa4e0cc890b1a6ccf8cce32944a7e7a49cae85
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lvm2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lvm2/default.nix b/nixos/tests/lvm2/default.nix
index ba1bdb5de545..346ec6739501 100644
--- a/nixos/tests/lvm2/default.nix
+++ b/nixos/tests/lvm2/default.nix
@@ -10,7 +10,7 @@ let
   tests = let callTest = p: lib.flip (import p) { inherit system pkgs; }; in {
     thinpool = { test = callTest ./thinpool.nix; kernelFilter = lib.id; };
     # we would like to test all versions, but the kernel module currently does not compile against the other versions
-    vdo = { test = callTest ./vdo.nix; kernelFilter = lib.filter (v: v == "6.1"); };
+    vdo = { test = callTest ./vdo.nix; kernelFilter = lib.filter (v: v == "latest"); };
 
 
     # systemd in stage 1
@@ -26,7 +26,7 @@ let
     };
     vdo-sd-stage-1 = {
       test = callTest ./systemd-stage-1.nix;
-      kernelFilter = lib.filter (v: v == "6.1");
+      kernelFilter = lib.filter (v: v == "latest");
       flavour = "vdo";
     };
   };
