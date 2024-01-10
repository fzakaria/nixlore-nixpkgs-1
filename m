From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nvidia-docker: add missing meta
Date: Wed, 10 Jan 2024 18:50:33 +0000
Message-ID: <280087.patch.416050421907@nixpkgs.nixlore.dev>
In-Reply-To: <280087@nixpkgs.nixlore.dev>
References: <280087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280087/commits/4160504219078cd25ab4c6a7785e0a10a57b8500
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/nvidia-container-toolkit/packages.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix
index 2d1058a00211..0ce76d5aed31 100644
--- a/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix
+++ b/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix
@@ -63,6 +63,7 @@ lib.makeScope newScope (
         self.nvidia-docker-unwrapped
         self.nvidia-container-toolkit-docker
       ];
+      inherit (self.nvidia-docker-unwrapped) meta;
     };
     nvidia-docker-unwrapped = self.callPackage ../nvidia-docker { };
 
@@ -72,6 +73,7 @@ lib.makeScope newScope (
         libnvidia-container
         self.nvidia-container-toolkit-podman
       ];
+      inherit (self.nvidia-container-toolkit-podman) meta;
     };
   }
 )
