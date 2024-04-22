From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Mon, 22 Apr 2024 21:13:53 +0000
Message-ID: <271071.rc1575365528@nixpkgs.nixlore.dev>
In-Reply-To: <271071.rc1573914355@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.rc1573914355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1575365528
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -43,16 +40,15 @@ let
> [...]
>    inherit (lib.attrsets) removeAttrs;
>  
> -  pname = if args ? name && args.name != null then args.name else args.pname;
> -  versionStr = optionalString (version != null) ("-" + version);
> -  name = pname + versionStr;
> +  name = args.name or "${args.pname}-${args.version}";
> +  executableName = args.pname or args.name;
> +  nameAttrs = lib.filterAttrs (key: value: builtins.elem key [ "name" "pname" "version" ]) args;

they're not removed, they're singled out. we pass them into the final drv
