From: "jeantil" <jeantil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sat, 26 Apr 2025 05:18:03 +0000
Message-ID: <332296.rc2061172288@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2061172288
X-GitHub-Login: jeantil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,234 @@
> [...]
> +    environment.systemPackages = [ cfg.package ];
> +
> +    # Make sure we have ipv6 support, and that forwarding is enabled
> +    networking.enableIPv6 = true;
> +    boot.kernel.sysctl = {
> +      "net.ipv4.conf.all.forwarding" = 1;
> +      "net.ipv6.conf.all.forwarding" = 1;
> +      "net.ipv6.ip_forward" = 1;

```
sudo sysctl net.ipv6.ip_forward
sysctl: cannot stat /proc/sys/net/ipv6/ip_forward: No such file or directory
```
the option is not listed in https://www.kernel.org/doc/html/latest/networking/ip-sysctl.html either 
according to various non-LLM sources this option is only available for ipv4
