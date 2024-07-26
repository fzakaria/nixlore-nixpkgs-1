From: "Lana Black" <lana@illuminati.industries>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solo5: fix tests with qemu 9
Date: Fri, 26 Jul 2024 12:43:14 +0000
Message-ID: <330164.patch.aefe3b7281e6@nixpkgs.nixlore.dev>
In-Reply-To: <330164@nixpkgs.nixlore.dev>
References: <330164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330164/commits/aefe3b7281e61ea79dc3c41639176e1c4f10ade0
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solo5/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solo5/package.nix b/pkgs/by-name/so/solo5/package.nix
index 1ca866c81e5e..8bd8a01e7f82 100644
--- a/pkgs/by-name/so/solo5/package.nix
+++ b/pkgs/by-name/so/solo5/package.nix
@@ -24,6 +24,13 @@ in stdenv.mkDerivation {
     sha256 = "sha256-J1xcL/AdcLQ7Ph3TFwEaS9l4cWjDQsTaXTdBDcT7p6E=";
   };
 
+  patches = [
+    (fetchurl {
+      url = "https://github.com/wegank/solo5/commit/38bacb4155b54447dcbefff1fdc5260e5e6e31a7.patch";
+      sha256 = "10dz4i1pvcdsv6pd9civipngfzs2k03wjaf65inh6jch1swm5r19";
+    })
+  ];
+
   hardeningEnable = [ "pie" ];
 
   configurePhase = ''
@@ -59,8 +66,6 @@ in stdenv.mkDerivation {
   checkPhase = ''
     runHook preCheck
     patchShebangs tests
-    substituteInPlace scripts/virtio-run/solo5-virtio-run.sh \
-      --replace " -no-acpi" ""
     ./tests/bats-core/bats ./tests/tests.bats
     runHook postCheck
   '';
