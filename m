From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Fix systemd-vconsole-setup
Date: Thu, 28 Mar 2024 11:48:49 +0000
Message-ID: <299456.r1965891748@nixpkgs.nixlore.dev>
In-Reply-To: <299456@nixpkgs.nixlore.dev>
References: <299456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299456#pullrequestreview-1965891748
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me, diff LGTM.

Tested by adding the following to my config:
```nix
{pkgs, config, ...}:

{
  console.font = "Lat2-Terminus16";
  boot.initrd.systemd.contents."/etc/kbd/consolefonts" =
    let
      cfg = config.console;
      consoleEnv = kbd: pkgs.buildEnv {
        name = "console-env";
        paths = [ kbd ] ++ cfg.packages;
        pathsToLink = [
          "/share/consolefonts"
          "/share/consoletrans"
          "/share/keymaps"
          "/share/unimaps"
        ];
      };
    in
    lib.mkIf (!cfg.earlySetup && cfg.font != null) { source = "${consoleEnv config.boot.initrd.systemd.package.kbd}/share/consolefonts"; };
}

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
