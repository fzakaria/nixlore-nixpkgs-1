From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Fri, 08 Dec 2023 10:56:27 +0000
Message-ID: <271071.rc1420276737@nixpkgs.nixlore.dev>
In-Reply-To: <271071.rc1412049720@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.rc1412049720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1420276737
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

bump. Personally i'd like to decouple the basename of the resulting `$out/bin` binary produced in `buildFHSEnvBubblewrap` from `pname` and `name` entirely.
