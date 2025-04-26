From: "jeantil" <jeantil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sat, 26 Apr 2025 05:36:49 +0000
Message-ID: <332296.rc2061178329@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2061178329
X-GitHub-Login: jeantil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,234 @@
> [...]
> +    boot.kernel.sysctl = {
> +      "net.ipv4.conf.all.forwarding" = 1;
> +      "net.ipv6.conf.all.forwarding" = 1;
> +      "net.ipv6.ip_forward" = 1;
> +
> +      # Make sure we accept IPv6 router advertisements from the local network interface
> +      "net.ipv6.conf.${cfg.backboneInterface}.accept_ra" = 2;
> +      "net.ipv6.conf.${cfg.backboneInterface}.accept_ra_rt_info_max_plen" = 64;

This one is much trickier : on my system the settings don't get applied upon boot 
```
> sudo sysctl net.ipv6.conf.all.disable_ipv6 net.ipv4.conf.all.forwarding net.ipv6.conf.all.forwarding net.ipv6.conf.all.accept_ra_rt_info_max_plen net.ipv6.conf.all.accept_ra net.ipv6.conf.wlp1s0.accept_ra net.ipv6.conf.wlp1s0.accept_ra_rt_info_max_plen
Place your finger on the fingerprint reader
net.ipv6.conf.all.disable_ipv6 = 0
net.ipv4.conf.all.forwarding = 1
net.ipv6.conf.all.forwarding = 1
net.ipv6.conf.all.accept_ra_rt_info_max_plen = 0
net.ipv6.conf.all.accept_ra = 1
net.ipv6.conf.wlp1s0.accept_ra = 0
net.ipv6.conf.wlp1s0.accept_ra_rt_info_max_plen = 64
```
however if I reload the settings
```
> sudo sysctl --system
# [...]
net.ipv4.conf.all.forwarding = 1
# [...]
net.ipv6.conf.all.disable_ipv6 = 0
net.ipv6.conf.all.forwarding = 1
net.ipv6.conf.default.disable_ipv6 = 0
net.ipv6.conf.default.use_tempaddr = 2
net.ipv6.conf.wlp1s0.accept_ra = 2
net.ipv6.conf.wlp1s0.accept_ra_rt_info_max_plen = 64
```
then they get applied. I found this thread about a similar problem https://discourse.nixos.org/t/kernel-sysctl-parameter-overriden/57308 
and the diagnostic is correct : on my machine, the network interface is renamed during the boot process 
```
sudo dmesg | grep wlp1s0
[    6.627570] mt7921e 0000:01:00.0 wlp1s0: renamed from wlan0
```
so for the settings to be applied  on boot they would need to target `wlan0`instead of `wlp1s0` however once the system is up and during a nixos switch they need to target `wlp1s0` 

I don't how to work around this apart from adding a config option such as `backboneInterfaceBootName` and changing this config to 
```
      "net.ipv6.conf.${cfg.backboneInterface}.accept_ra" = 2;
      "net.ipv6.conf.${cfg.backboneInterface}.accept_ra_rt_info_max_plen" = 64;
      "net.ipv6.conf.${cfg.backboneInterfaceBootName}.accept_ra" = 2;
      "net.ipv6.conf.${cfg.backboneInterfaceBootName}.accept_ra_rt_info_max_plen" = 64;
``` 
or switching to `.all` which may not be desirable ( I have reached the limit of my ipv6 networking knowledge ):
```
      "net.ipv6.conf.all.accept_ra" = 2;
      "net.ipv6.conf.all.accept_ra_rt_info_max_plen" = 64;
```
