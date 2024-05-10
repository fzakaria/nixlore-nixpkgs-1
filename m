From: "Istvan Ruzman" <istvan@ruzman.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh: don't write addressfamily with default value in config
Date: Fri, 10 May 2024 15:45:56 +0000
Message-ID: <310621.patch.92a6247bc23a@nixpkgs.nixlore.dev>
In-Reply-To: <310621@nixpkgs.nixlore.dev>
References: <310621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310621/commits/92a6247bc23a9242a59b4656e7ea635cb4640197
X-GitHub-Login: Istvan91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 0692dd46f7d0..f2ef248d7866 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -293,9 +293,9 @@ in
 
         # Generated options from other settings
         Host *
-        AddressFamily ${if config.networking.enableIPv6 then "any" else "inet"}
         GlobalKnownHostsFile ${builtins.concatStringsSep " " knownHostsFiles}
 
+        ${lib.optionalString (!config.networking.enableIPv6) "AddressFamily inet"}
         ${lib.optionalString cfg.setXAuthLocation "XAuthLocation ${pkgs.xorg.xauth}/bin/xauth"}
         ${lib.optionalString (cfg.forwardX11 != null) "ForwardX11 ${if cfg.forwardX11 then "yes" else "no"}"}
 
