From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gpu-screen-recorder: Remove `nice` wrapper due to upstream bug
Date: Sun, 18 Aug 2024 08:38:50 +0000
Message-ID: <335546.patch.6a565a077f6b@nixpkgs.nixlore.dev>
In-Reply-To: <335546@nixpkgs.nixlore.dev>
References: <335546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335546/commits/6a565a077f6b516767907635b630b88bf78d0bae
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gpu-screen-recorder.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 23905aa5f0d7..61c88f337326 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -28,12 +28,10 @@ in {
       capabilities = "cap_sys_admin+ep";
       source = "${package}/bin/gsr-kms-server";
     };
-    security.wrappers."gpu-screen-recorder" = {
-      owner = "root";
-      group = "root";
-      capabilities = "cap_sys_nice+ep";
-      source = "${package}/bin/gpu-screen-recorder";
-    };
+
+    # The `cap_sys_nice` wrapper for `gpu-screen-recorder` is currently removed due to an upstream issue.
+    # See the following link for more details:
+    # https://git.dec05eba.com/gpu-screen-recorder/tree/extra/meson_post_install.sh?id=78e4620d9c87493509ff5bda2de11b7c36320287#n7
 
     environment.etc."modprobe.d/gsr-nvidia.conf".source = "${package}/lib/modprobe.d/gsr-nvidia.conf";
   };
