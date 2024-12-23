From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/gpu-screen-recorder: add `cap_sys_nice` back
Date: Mon, 23 Dec 2024 04:30:32 +0000
Message-ID: <367552.patch.f18cf012cfef@nixpkgs.nixlore.dev>
In-Reply-To: <367552@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552/commits/f18cf012cfef88a114ab2c414e6302fec9a5e929
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7b69d089ca4c96096f06ed848d55a28e41d6b271, because gpu-screen-recorder 5.5.2 fixes the original issue.
---
 nixos/modules/programs/gpu-screen-recorder.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 5a9401943dfe..156123de7a38 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -34,6 +34,12 @@ in
       capabilities = "cap_sys_admin+ep";
       source = "${package}/bin/gsr-kms-server";
     };
+    security.wrappers."gpu-screen-recorder" = {
+      owner = "root";
+      group = "root";
+      capabilities = "cap_sys_nice+ep";
+      source = "${package}/bin/gpu-screen-recorder";
+    };
   };
 
   meta.maintainers = with lib.maintainers; [ timschumi ];
