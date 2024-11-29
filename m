From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: elaborate properly with non-matching system / config / parsed args
Date: Fri, 29 Nov 2024 18:19:04 +0000
Message-ID: <351608.rc1863837628@nixpkgs.nixlore.dev>
In-Reply-To: <351608.patch.3c21a5c9d6c8@nixpkgs.nixlore.dev>
References: <351608@nixpkgs.nixlore.dev> <351608.patch.3c21a5c9d6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351608#discussion_r1863837628
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -55,24 +55,34 @@ let
> [...]
> +  elaborate = systemOrArgs: let
> +    allArgs = systemToAttrs systemOrArgs;
> +
> +    # Those two will always be derived from "config", if given, so they should NOT
> +    # be overridden further down with "// args".
> +    args = builtins.removeAttrs allArgs [ "parsed" "system" ];
>  
>      # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.

Soon!
