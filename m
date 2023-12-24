From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: Add documentation
Date: Sun, 24 Dec 2023 12:01:41 +0000
Message-ID: <275902.rc1435813398@nixpkgs.nixlore.dev>
In-Reply-To: <275902.patch.da61f0320fc5@nixpkgs.nixlore.dev>
References: <275902@nixpkgs.nixlore.dev> <275902.patch.da61f0320fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275902#discussion_r1435813398
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.md b/nixos/modules/services/networking/dnsmasq.md
> @@ -0,0 +1,68 @@
> [...]
> +  services.dnsmasq = {
> +    enable = true;
> +    settings = {
> +      interface = "eth0";
> +      bind-interfaces = true; # Only bind to the specified interface
> +      dhcp-authoritative = true; # Should be set when dnsmasq is definitely the only DHCP server on a network
> +
> +      server = config.networking.nameservers;

```suggestion
      # upstream dns servers to which requests should be forwarded
      server = config.networking.nameservers;
```
