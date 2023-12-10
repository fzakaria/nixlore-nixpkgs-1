From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Sun, 10 Dec 2023 10:42:32 +0000
Message-ID: <271071.rc1421725963@nixpkgs.nixlore.dev>
In-Reply-To: <271071.rc1412049720@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.rc1412049720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1421725963
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -27,13 +27,13 @@
> [...]
>  with builtins;
>  let
> -  pname = if args ? name && args.name != null then args.name else args.pname;
> -  versionStr = lib.optionalString (version != null) ("-" + version);
> -  name = pname + versionStr;
> +  name = if args ? name && args.name != null then args.name else "${pname}-${version}";
> +  pname = if args ? pname && args.pname != null then args.pname else lib.getName args.name;
> +  version = if args ? version && args.version != null then args.version else lib.getVersion args.name;

> first building a combined name and then trying to parse the individual parts out again

This is not the case in this PR. If pname or version is passed in then they are used as is with no modification. Only if pname or version is missing are they extracted from name.
