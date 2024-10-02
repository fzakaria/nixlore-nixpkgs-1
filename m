From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/stateVersion: Add container or other loc to context
Date: Wed, 02 Oct 2024 17:03:54 +0000
Message-ID: <345975.patch.406a76afce97@nixpkgs.nixlore.dev>
In-Reply-To: <345975@nixpkgs.nixlore.dev>
References: <345975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345975/commits/406a76afce97175c170040155eb4ecb439e9dcfa
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/version.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index db917f73a064..adb249c44014 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -156,7 +156,7 @@ in
       # Doing this also means fixing the comment in nixos/modules/testing/test-instrumentation.nix
       apply = v:
         lib.warnIf (options.system.stateVersion.highestPrio == (lib.mkOptionDefault { }).priority)
-          "system.stateVersion is not set, defaulting to ${v}. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion."
+          "${config.system.diagnostics.prefix}system.stateVersion is not set, defaulting to ${v}. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion."
           v;
       default = cfg.release;
       defaultText = literalExpression "config.${opt.release}";
