From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: init
Date: Tue, 26 Nov 2024 09:35:50 +0000
Message-ID: <358941.rc1858134547@nixpkgs.nixlore.dev>
In-Reply-To: <358941.rc1857404088@nixpkgs.nixlore.dev>
References: <358941@nixpkgs.nixlore.dev> <358941.rc1857404088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358941#discussion_r1858134547
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/buffyboard.nix b/nixos/modules/services/hardware/buffyboard.nix
> @@ -0,0 +1,122 @@
> [...]
> +        "" # clear default ExecStart
> +        (lib.escapeShellArgs ([ (lib.getExe' cfg.package "buffyboard") ] ++ cfg.extraFlags))
> +      ];
> +      wantedBy = [ "getty.target" ];
> +      before = [ "getty.target" ];
> +    };
> +
> +    environment.etc."buffyboard.conf".source = configFile;

i've updated the patch to use `--config-override`.

with `services.buffyboard.enable = true` and everything defaulted, the module generates a config file like this:
```ini
[input]

[quirks]

[theme]
```

it's not literally an empty file, but buffyboard accepts it. i can test the empty file if you think that's important, but seems the only way we'd end up with that is if the user explicitly overrode the module for that.
