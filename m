From: "importantblimp" <20533356+importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ollama: Fix race condition with AMD GPU driver on boot
Date: Fri, 04 Jul 2025 09:29:44 +0000
Message-ID: <422355.patch.3f5015bd25cb@nixpkgs.nixlore.dev>
In-Reply-To: <422355@nixpkgs.nixlore.dev>
References: <422355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422355/commits/3f5015bd25cb19bcbc733b5727a4361b2d540726
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #419097

It was possible for the Ollama service to load before the AMD GPU driver had
finished loading on boot.
As a result the `/sys/class/kfd/kfd/topology/nodes/*/properties` path didn't
exist and Ollama would fallback to execution on the CPU.
This change also requires users to have `boot.kernelModules = [ "amdgpu" ];`
in their configuration to ensure that `/etc/modules.d/nixos.conf` is
populated and `systemd-modules-load.service` waits on the driver.
---
 nixos/modules/services/misc/ollama.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index d6de23fe4c40..74d2aed5208d 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -186,7 +186,10 @@ in
     systemd.services.ollama = {
       description = "Server for local large language models";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
+      after = [
+        "network.target"
+        "systemd-modules-load.service"
+      ];
       environment =
         cfg.environmentVariables
         // {
