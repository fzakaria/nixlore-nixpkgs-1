From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_rpi: Ignore config errors
Date: Thu, 23 Jan 2025 15:01:27 +0000
Message-ID: <376146.patch.abbe3bc86a3d@nixpkgs.nixlore.dev>
In-Reply-To: <376146@nixpkgs.nixlore.dev>
References: <376146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376146/commits/abbe3bc86a3d324ae44906b1f17185e6d92e8c17
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The RPi kernels stopped building after 37789d9eaa566f5d0bdeaaecd9cb3b0991dab6e9
---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index 247da436949c..925c5fe36ebf 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -39,6 +39,8 @@ lib.overrideDerivation
         }
         .${toString rpiVersion};
 
+      ignoreConfigErrors = true;
+
       features = {
         efiBootStub = false;
       } // (args.features or { });
