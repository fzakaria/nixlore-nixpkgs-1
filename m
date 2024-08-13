From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ts-warp: init 1.5.4
Date: Tue, 13 Aug 2024 22:13:15 +0000
Message-ID: <334469.rc1715997336@nixpkgs.nixlore.dev>
In-Reply-To: <334469.rc1715966012@nixpkgs.nixlore.dev>
References: <334469@nixpkgs.nixlore.dev> <334469.rc1715966012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334469#discussion_r1715997336
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/ts-warp/package.nix b/pkgs/by-name/ts/ts-warp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-iozjUHdiiP9Wg86W/LGUucd3sLC8gHMcYAbyAHT7WrQ=";
> +  };
> +
> +  nativeBuildInputs = [ which ];
> +
> +  PREFIX = "$(out)";
> +
> +  installFlags = [ "PREFIX=$(out)" ];

For some reason, the configure phase always tries checking for the default PREFIX (which is `/usr/local /opt $HOME`) which doesn't exist on NixOS and totally ignores the `makeFlagsArray` `$PREFIX`. So the check phase fails on NixOS if I don't set the `$PREFIX` environment variable the way I did. Is there a better way to set an environment variable?
