From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Fri, 09 May 2025 02:46:38 +0000
Message-ID: <404871.rc2080813079@nixpkgs.nixlore.dev>
In-Reply-To: <404871.patch.136d3d5cb1ac@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev> <404871.patch.136d3d5cb1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#discussion_r2080813079
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,324 @@
> [...]
> +            async_transactions = false;
> +          };
> +
> +          bridge = {
> +            username_template = "discord_{{.}}";
> +            displayname_template = "'{{or .GlobalName .Username}}{{if .Bot}} (bot){{end}}'";
> +            channel_name_template = "'{{if or (eq .Type 3) (eq .Type 4)}}{{.Name}}{{else}}#{{.Name}}{{end}}'";
> +            guild_name_template = "'{{.Name}}'";

```suggestion
            displayname_template = "{{or .GlobalName .Username}}{{if .Bot}} (bot){{end}}";
            channel_name_template = "{{if or (eq .Type 3) (eq .Type 4)}}{{.Name}}{{else}}#{{.Name}}{{end}}";
            guild_name_template = "{{.Name}}";
```
