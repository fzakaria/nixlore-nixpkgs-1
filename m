From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/terminfo: always use buildPlatform's terminfo
Date: Sat, 04 May 2024 20:45:51 +0000
Message-ID: <309108.patch.f7b1f7b51c36@nixpkgs.nixlore.dev>
In-Reply-To: <309108@nixpkgs.nixlore.dev>
References: <309108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309108/commits/f7b1f7b51c3671ce65009d7e3e36334a7391cf12
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many terminal packages don't cross compile, so this module is not usable
for nixos configurations that are cross-compiled. We can use the
`buildPlatform`'s derivation for each terminal so that we can properly
obtain the terminfo files. Terminfo files (AFAIK) are small files that
contain data about terminal capability, so they should never have any
runtime dependencies that would cause any executables or otherwise
incompatible outputs from the `buildPlatform` to leak into the nixos
config's closure.
---
 nixos/modules/config/terminfo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
index 4b58605aa7f1..b538d749ffcb 100644
--- a/nixos/modules/config/terminfo.nix
+++ b/nixos/modules/config/terminfo.nix
@@ -31,7 +31,7 @@ with lib;
     # attrNames (filterAttrs
     #  (_: drv: (builtins.tryEval (isDerivation drv && drv ? terminfo)).value)
     #  pkgs)
-    environment.systemPackages = mkIf config.environment.enableAllTerminfo (map (x: x.terminfo) (with pkgs; [
+    environment.systemPackages = mkIf config.environment.enableAllTerminfo (map (x: x.terminfo) (with pkgs.pkgsBuildBuild; [
       alacritty
       contour
       foot
