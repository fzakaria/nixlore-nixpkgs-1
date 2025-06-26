From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/netbird: robustness improvements
Date: Thu, 26 Jun 2025 11:59:18 +0000
Message-ID: <420183.rc2168896678@nixpkgs.nixlore.dev>
In-Reply-To: <420183.patch.17c0c3293d09@nixpkgs.nixlore.dev>
References: <420183@nixpkgs.nixlore.dev> <420183.patch.17c0c3293d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420183#discussion_r2168896678
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -471,6 +473,17 @@ in
> [...]
>  
> +      # Ports opened on a specific
> +      networking.firewall.interfaces = listToAttrs (
> +        toClientList (client: {
> +          name = client.interface;
> +          value.allowedUDPPorts =
> +            [ ]
> +            ++ optional client.openFirewall 5353 # required for the DNS forwarding/routing to work

```suggestion
            ++ optionals client.openFirewall [ 5353 ] # required for the DNS forwarding/routing to work
```

Optional (no pun intended!): use `optionals` to explicitly show that this is a list that is expected.
