From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Tue, 21 Jan 2025 00:57:41 +0000
Message-ID: <354733.rc1922943311@nixpkgs.nixlore.dev>
In-Reply-To: <354733.rc1922712990@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.rc1922712990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1922943311
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
> @@ -32,6 +32,21 @@ in
>          type = lib.types.lines;
>        };
>  
> +      extraPackages = lib.mkOption {
> +        default = (ps: [ ]);
> +        type = with lib.types; coercedTo (listOf lib.types.package) (v: (_: v)) (functionTo (listOf lib.types.package));

I didn't intend for it, but I guess the type system is just smart about it, very neat :D
