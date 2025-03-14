From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Fri, 14 Mar 2025 15:19:21 +0000
Message-ID: <386060.c2725012580@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-2725012580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having troubles getting this to function in NixOS 24.11
```bash
sudo nix-channel --add https://github.com/MakiseKurisu/nixpkgs/archive/refs/heads/incusd.tar.gz incusd && sudo nix-channel --update
```
```nix
disabledModules = [ "virtualisation/incus.nix" ];
imports = [
        ./hardware-configuration.nix
       <incusd/nixos/modules/virtualisation/incus.nix>
];

# Incus
virtualisation.incus = {
        enable = true;
        package = pkgs.incus;
        softDaemonRestart = false;
};
security.apparmor = {
        enable = true;
};
```
```
mar 14 16:16:58 tank systemd[1]: Starting Load AppArmor policies...
mar 14 16:16:58 tank apparmor_parser[31526]: Cache miss: /nix/store/pgk33g116pc26gv3l96yzikk0ghdhp0g-bin.lxc-start
mar 14 16:16:58 tank apparmor_parser[31526]: Addition succeeded for "/usr/bin/lxc-start".
mar 14 16:16:58 tank apparmor_parser[31545]: AppArmor parser error for /nix/store/cza95fq1ihbxi6szl4ci7w8lvsh4ya4w-incusd in profile /nix/store/cza95fq1ihbxi6szl4ci7w8lvsh4ya4w-incusd at line 9: Could not open '/var/lib/incus/security/apparmor/cache'
mar 14 16:16:58 tank systemd[1]: apparmor.service: Main process exited, code=exited, status=1/FAILURE
mar 14 16:16:58 tank systemd[1]: apparmor.service: Failed with result 'exit-code'.
mar 14 16:16:58 tank systemd[1]: Failed to start Load AppArmor policies.
warning: error(s) occurred while switching to the new configuration
```
