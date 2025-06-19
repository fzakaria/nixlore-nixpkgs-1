From: "Ofek" <ofek4430@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update tailscale.nix
Date: Thu, 19 Jun 2025 22:39:59 +0000
Message-ID: <418285.patch.c4884472b3ff@nixpkgs.nixlore.dev>
In-Reply-To: <418285@nixpkgs.nixlore.dev>
References: <418285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418285/commits/c4884472b3ff7dcb01fad7953dc71daf949b5695
X-GitHub-Login: Kasper24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix tailscaled-autoconnect blocking indefinitely when connection is unsuccessful
---
 nixos/modules/services/networking/tailscale.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 42e4df10564d..c52e01ce4afe 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -189,9 +189,16 @@ in
           ];
         in
         ''
-          while [[ "$(${statusCommand})" == "NoState" ]]; do
+          count=0
+          maxRetries=10
+          while [[ "$(${statusCommand})" == "NoState" && $count -lt $maxRetries ]]; do
             sleep 0.5
+            count=$((count + 1))
           done
+          if [[ $count -eq $maxRetries ]]; then
+            echo "Failed to get initial status after ''${maxRetries} retries."
+            exit 1
+          fi
           status=$(${statusCommand})
           if [[ "$status" == "NeedsLogin" || "$status" == "NeedsMachineAuth" ]]; then
             ${lib.getExe cfg.package} up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
