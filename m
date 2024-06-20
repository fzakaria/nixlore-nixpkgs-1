From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/console: add systemd-getty-generator
Date: Thu, 20 Jun 2024 22:36:12 +0000
Message-ID: <321358.patch.bf8b3faa4064@nixpkgs.nixlore.dev>
In-Reply-To: <321358@nixpkgs.nixlore.dev>
References: <321358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321358/commits/bf8b3faa40640de75392b216b1b9813c50eff9f5
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-getty-generator` is helpful for automatically adding a getty
instance for all consoles enabled via the kernel command line with
`console=`.
---
 nixos/modules/config/console.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 5aadc0836fe7..dcd56535547e 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -145,6 +145,8 @@ in
     (mkIf cfg.enable (mkMerge [
       { environment.systemPackages = [ pkgs.kbd ];
 
+        systemd.generators.systemd-getty-generator = "${config.systemd.package}/lib/systemd/system-generators/systemd-getty-generator";
+
         # Let systemd-vconsole-setup.service do the work of setting up the
         # virtual consoles.
         environment.etc."vconsole.conf".source = vconsoleConf;
