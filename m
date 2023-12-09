From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Sat, 09 Dec 2023 01:49:24 +0000
Message-ID: <271071.rc1421204452@nixpkgs.nixlore.dev>
In-Reply-To: <271071.rc1412049720@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.rc1412049720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1421204452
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

> but it has nothing to do with *the concern I voiced here*.

Then _please_ reply to our questions about what it _is_ you prefer. Both i ask clarifying questions (https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1412737161) abd the parallel effort asks clarifying questions (https://github.com/NixOS/nixpkgs/pull/262506#issuecomment-1817481064). The only feedback I'm working with is:

* > I've tried adding pname support to appimage tools "properly" a little while ago but haven't found the time to finish it yet.
* > Please split this out into two PRs.
* > I don't think we should ever "infer" pname from a name
