From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: init
Date: Mon, 25 Nov 2024 22:05:11 +0000
Message-ID: <358941.rc1857404088@nixpkgs.nixlore.dev>
In-Reply-To: <358941.patch.900bd0d8e620@nixpkgs.nixlore.dev>
References: <358941@nixpkgs.nixlore.dev> <358941.patch.900bd0d8e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358941#discussion_r1857404088
X-GitHub-Login: Luflosi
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

Instead of a global file, we could use the `--config-override` CLI argument. Are there any downsides to that approach?
