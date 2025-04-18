From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option
Date: Fri, 18 Apr 2025 15:27:40 +0000
Message-ID: <398717.rc2050772265@nixpkgs.nixlore.dev>
In-Reply-To: <398717.rc2043364369@nixpkgs.nixlore.dev>
References: <398717@nixpkgs.nixlore.dev> <398717.rc2043364369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398717#discussion_r2050772265
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -119,18 +142,19 @@ in
> [...]
> +            rm -rf "$out/share/fish"
>            '';
>          })
>        ];
>  
> -      variables = {
> -        DIRENV_CONFIG = "/etc/direnv";
> -        DIRENV_LOG_FORMAT = lib.mkIf cfg.silent "";

For pure direnv, that codepath only gets followed if the toml config doesn't already exist.
https://github.com/direnv/direnv/blob/v2.36.0/internal/cmd/config.go#L138

```go
	if config.TomlPath != "" {
                // snip...

		format, ok := env["DIRENV_LOG_FORMAT"]
		if ok {
			config.LogFormat = format
		} else if global.LogFormat != "" {
			config.LogFormat = global.LogFormat
		}
```

We're explicitly setting the conf dir here, and placing a file there, so the envvar won't do anything. (Although it's unclear to me why the envvar didn't work even with the file not-present.)

For nix-direnv, I don't really understand the linked PR, I'm using nix-direnv and don't see any errors.
