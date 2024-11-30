From: =?utf-8?q?Gy=C3=B6rgy_Kurucz?= <me@kuruczgy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: enable all freedreno kernel mode driver
Date: Sat, 30 Nov 2024 22:06:43 +0000
Message-ID: <360572.patch.5931ac4ea934@nixpkgs.nixlore.dev>
In-Reply-To: <360572@nixpkgs.nixlore.dev>
References: <360572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360572/commits/5931ac4ea9347219ea51192f016e3d302c209250
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`virtio` is used with a virtio-gpu device supporting drm native context.
I don't know the use-cases for `wsl` and `kgsl`, but let's just enable
them too.
---
 pkgs/development/libraries/mesa/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index fb5f6b1d817c..c3e5f1392757 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -201,6 +201,11 @@ in stdenv.mkDerivation {
     (lib.mesonBool "osmesa" true) # used by wine
     (lib.mesonBool "teflon" true) # TensorFlow frontend
 
+    # Enable all freedreno kernel mode drivers. (For example, virtio can be
+    # used with a virtio-gpu device supporting drm native context.) This option
+    # is ignored when freedreno is not being built.
+    (lib.mesonOption "freedreno-kmds" "msm,kgsl,virtio,wsl")
+
     # Enable Intel RT stuff when available
     (lib.mesonBool "install-intel-clc" true)
     (lib.mesonEnable "intel-rt" stdenv.hostPlatform.isx86_64)
