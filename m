From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: fix error when switching between writable and none writable lovelace config
Date: Sat, 02 Dec 2023 21:46:35 +0000
Message-ID: <271760.rc1412881938@nixpkgs.nixlore.dev>
In-Reply-To: <271760.patch.57bfbc781c39@nixpkgs.nixlore.dev>
References: <271760@nixpkgs.nixlore.dev> <271760.patch.57bfbc781c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271760#discussion_r1412881938
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -455,10 +455,13 @@ in {
>            ln -s /etc/home-assistant/configuration.yaml "${cfg.configDir}/configuration.yaml"
>          '';
>          copyLovelaceConfig = if cfg.lovelaceConfigWritable then ''
> +          # delete potential dangling symlink caused by switching writable config
> +          if [[ -L ${cfg.configDir}/ui-lovelace.yaml ]]; then
> +            rm -f "${cfg.configDir}/ui-lovelace.yaml"
> +          fi

```suggestion
          rm -f "${cfg.configDir}/ui-lovelace.yaml"
```

We're overwriting the file anyway, so this shouldn't make much of a difference. Let's not overcomplicate the logic here.
