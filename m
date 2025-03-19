From: =?utf-8?q?Jakub_Soko=C5=82owski?= <jakub@status.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/version: show system name in stateVersion warning
Date: Wed, 19 Mar 2025 21:51:16 +0000
Message-ID: <391388.patch.af6b66a196b9@nixpkgs.nixlore.dev>
In-Reply-To: <391388@nixpkgs.nixlore.dev>
References: <391388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391388/commits/af6b66a196b92b262fee8af74d5f19d5fd6ff8de
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently ther is no way to figure out if the warning is for the host
or for a container or some other virtualized system crated by NixOS.

Signed-off-by: Jakub Sokołowski <jakub@status.im>
---
 nixos/modules/misc/version.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 2a7c028a2b38..5aef546c95ef 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -220,7 +220,7 @@ in
       apply =
         v:
         lib.warnIf (options.system.stateVersion.highestPrio == (lib.mkOptionDefault { }).priority)
-          "system.stateVersion is not set, defaulting to ${v}. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion."
+          "system.stateVersion is not set for config '${config.system.name}', defaulting to ${v}. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion."
           v;
       default = cfg.release;
       defaultText = literalExpression "config.${opt.release}";
