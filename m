From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Sun, 10 Dec 2023 11:15:29 +0000
Message-ID: <271071.rc1421730615@nixpkgs.nixlore.dev>
In-Reply-To: <271071.rc1412049720@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.rc1412049720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1421730615
X-GitHub-Login: Atemu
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

I've got my changes cleaned up. There's still some bugs left to squish but just so that we don't duplicate work here: https://github.com/Atemu/nixpkgs/commit/258615c7d351e05b02dd2797779e493ee27fe34a
