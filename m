From: "Michael Hoang" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/networking/tailscale.nix
Date: Thu, 29 Aug 2024 15:35:17 +0000
Message-ID: <338210.patch.d25d241e3819@nixpkgs.nixlore.dev>
In-Reply-To: <338210@nixpkgs.nixlore.dev>
References: <338210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338210/commits/d25d241e3819fbeded149f6e2cd4d89d0887cdb0
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/networking/tailscale.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index b00af075d02f..2acae677390c 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -123,7 +123,7 @@ in {
       };
       # https://github.com/tailscale/tailscale/blob/v1.72.1/ipn/backend.go#L24-L32
       script = let
-        statusCommand = "${lib.getExe cfg.package} status --json | ${lib.getExe pkgs.jq} -r '.BackendState'";
+        statusCommand = "${lib.getExe cfg.package} status --json --peers=false | ${lib.getExe pkgs.jq} -r '.BackendState'";
       in ''
         while [[ "$(${statusCommand})" == "NoState" ]]; do
           sleep 0.5
