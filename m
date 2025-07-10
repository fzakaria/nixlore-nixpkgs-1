From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules: add nominatim module and test
Date: Thu, 10 Jul 2025 13:09:44 +0000
Message-ID: <420050.rc2197692200@nixpkgs.nixlore.dev>
In-Reply-To: <420050.rc2197247897@nixpkgs.nixlore.dev>
References: <420050@nixpkgs.nixlore.dev> <420050.rc2197247897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420050#discussion_r2197692200
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nominatim.nix b/nixos/tests/nominatim.nix
> @@ -0,0 +1,187 @@
> [...]
> +
> +  nodes = {
> +    # nominatim - self contained host
> +    nominatim =
> +      { config, pkgs, ... }:
> +      {
> +        # Nominatim
> +        services.nominatim = {

Thanks. I also had to disable the firewall:

```nix
networking.firewall.enable = false;
```

But just forwarding `80` is enough to access the service.
