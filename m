From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rustdesk-server: suppport enable rustdesk's signal server and relay server seperately and rename an option
Date: Tue, 03 Sep 2024 20:35:09 +0000
Message-ID: <333023.rc1742656343@nixpkgs.nixlore.dev>
In-Reply-To: <333023.patch.97f1e5df091a@nixpkgs.nixlore.dev>
References: <333023@nixpkgs.nixlore.dev> <333023.patch.97f1e5df091a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333023#discussion_r1742656343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
> @@ -18,30 +18,54 @@ in {
> [...]
> -      description = ''
> -        A list of extra command line arguments to pass to the `hbbr` process.
> -      '';
> +    relay = {
> +      enable = mkOption {
> +        type = bool;
> +        default = config.services.rustdesk-server.enable;
> +        defaultText = literalExpression "config.services.rustdesk-server.enable";

```suggestion
        default = true;
```
