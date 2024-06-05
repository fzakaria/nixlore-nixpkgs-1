From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/{ollama,open-webui}: minor service update
Date: Wed, 05 Jun 2024 04:59:06 +0000
Message-ID: <317286.rc1626948643@nixpkgs.nixlore.dev>
In-Reply-To: <317286.patch.c54890e22636@nixpkgs.nixlore.dev>
References: <317286@nixpkgs.nixlore.dev> <317286.patch.c54890e22636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317286#discussion_r1626948643
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -116,6 +116,13 @@ in
> [...]
>          '';
>        };
> +      openFirewall = lib.mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to open the default ports in the firewall for the Ollama server.
> +        '';

```suggestion
        description = ''
          Whether to open the firewall for ollama.
          This adds `services.ollama.port` to `networking.firewall.allowedTCPPorts`.
        '';
```

I feel like this could be worded more specifically to be more understandable. It doesn't need to be my suggestion, but the current description feels a little imprecise/ambiguous to me.
