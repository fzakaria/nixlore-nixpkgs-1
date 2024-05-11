From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Request to Added temp-throttle package
Date: Sat, 11 May 2024 12:47:05 +0000
Message-ID: <307074.rc1597443359@nixpkgs.nixlore.dev>
In-Reply-To: <307074.patch.64b8de4b08e2@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev> <307074.patch.64b8de4b08e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074#discussion_r1597443359
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
> @@ -0,0 +1,73 @@
> [...]
> +      description =
> +        "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
> +      wantedBy = [ "basic.target" ];
> +      serviceConfig = with builtins; {
> +        ExecStart = "${cfg.package}/bin/temp-throttle -c "
> +          + toFile "temp-throttle.conf" configFile;
> +        Type = "simple";
> +      };

```suggestion
      serviceConfig.ExecStart = "${cfg.package}/bin/temp-throttle -c ${configFile}";
```
`Type=simple` is the default.
