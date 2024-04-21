From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Sun, 21 Apr 2024 20:56:11 +0000
Message-ID: <271071.rc1573914355@nixpkgs.nixlore.dev>
In-Reply-To: <271071.patch.eb02e003b067@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.patch.eb02e003b067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1573914355
X-GitHub-Login: Atemu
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

Why do we need to remove these attrs again? A comment explaining this would be nice.
