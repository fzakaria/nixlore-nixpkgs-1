From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Tue, 28 Apr 2026 09:28:19 +0000
Message-ID: <349734.c4333993657@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-4333993657
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since they removed the arguments a few weeks ago, I do this in my config:
```Nix
{ self, config, pkgs, ... }:

let
  tmpCfgDir = config.system.autoUpgrade.flake;
in
{
  system.autoUpgrade = {
    flake = "/tmp/nixos-config";
    flags = [ "--print-build-logs" ];
  };

  systemd.services."nixos-upgrade" = {
    path = [ pkgs.rsync ];
    serviceConfig = {
      PrivateTmp = "yes";
      ExecStartPre = (pkgs.writeShellScript "copy-nixos-config" ''
        rsync -rlpt --delete ${self.outPath}/ ${tmpCfgDir}/
        cd ${tmpCfgDir}/ || exit 1
        nix flake update nixpkgs some-other-input
        exit 0
      '');
      ExecStartPost = (pkgs.writeShellScript "cleanup-nixos-auto-upgrade" ''
        rm -fr ${tmpCfgDir}
        exit 0
      '');
    };
  };
}
```
This copies the data to the `/tmp` directory prior to running the main update service. Because we do not overwrite `ExecStart`, the main update service is unaffected. I don't know if the arguments were added back to the `nixos-rebuild`. However, to me, this seemed a more stable option than important arguments constantly disappearing. It bugged me that they even updated `nixos-25.11` (stable) with this change and it took two weeks to realize why the updates on my servers are failing. Unlike [zackw's post](https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-4331483383), this does not rewrite the entire update service.
