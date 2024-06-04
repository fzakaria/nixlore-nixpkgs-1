From: "Rutrum" <dave@rutrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add nvidia-ctk with nvidia-container-toolkit
Date: Tue, 04 Jun 2024 13:59:49 +0000
Message-ID: <317199.patch.499c8c27aa1d@nixpkgs.nixlore.dev>
In-Reply-To: <317199@nixpkgs.nixlore.dev>
References: <317199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317199/commits/499c8c27aa1d4d792730198569b0bff6ea62258f
X-GitHub-Login: rutrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/hardware/nvidia-container-toolkit/default.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
index bd12667a5647..2f91ad97e0b8 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -94,6 +94,8 @@
            containerPath = "/usr/bin/nvidia-debugdump"; }
          { hostPath = lib.getExe' nvidia-driver "nvidia-powerd";
            containerPath = "/usr/bin/nvidia-powerd"; }
+         { hostPath = lib.getExe' nvidia-driver "nvidia-ctk";
+           containerPath = "/usr/bin/nvidia-ctk"; }
          { hostPath = lib.getExe' nvidia-driver "nvidia-smi";
            containerPath = "/usr/bin/nvidia-smi"; }])
       # nvidia-docker 1.0 uses /usr/local/nvidia/lib{,64}
