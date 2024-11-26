From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: init
Date: Tue, 26 Nov 2024 06:10:53 +0000
Message-ID: <358941.rc1857856987@nixpkgs.nixlore.dev>
In-Reply-To: <358941.rc1857404088@nixpkgs.nixlore.dev>
References: <358941@nixpkgs.nixlore.dev> <358941.rc1857404088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358941#discussion_r1857856987
X-GitHub-Login: hustlerone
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

It looks like it's kind of the same with the config override on unl0kr.

There should be no downsides, but a completely empty config file should be tested first
