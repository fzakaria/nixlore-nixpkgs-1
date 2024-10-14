From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Mon, 14 Oct 2024 16:40:44 +0000
Message-ID: <348396.rc1799812310@nixpkgs.nixlore.dev>
In-Reply-To: <348396.rc1799758621@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev> <348396.rc1799758621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#discussion_r1799812310
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
> @@ -341,25 +341,66 @@ in {
>            '' }
>            chmod 640 ${runConfig}
>          '';
> -        serviceConfig = {
> +        serviceConfig = rec {

Thanks, I created that list for synapse based on https://bgpfilterguide.nlnog.net/guides/bogon_prefixes/. Was thinking about including it, but that would make it hard to override, unless we make it an option.

That being said, coturn supports a `denied-peer-ip` setting, but it wants a non-cidr `<from>-<to>` format from what I remember.
```nix
    extraConfig = ''
      denied-peer-ip=10.0.0.0-10.255.255.255
      denied-peer-ip=192.168.0.0-192.168.255.255
      denied-peer-ip=172.16.0.0-172.31.255.255
    '';
```
