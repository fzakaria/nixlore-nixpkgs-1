From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Fri, 22 Dec 2023 16:20:28 +0000
Message-ID: <271071.rc1435197269@nixpkgs.nixlore.dev>
In-Reply-To: <271071.patch.eb02e003b067@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.patch.eb02e003b067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1435197269
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -29,20 +26,19 @@
> [...]
>  with builtins;
>  let
> -  pname = if args ? name && args.name != null then args.name else args.pname;
> -  versionStr = lib.optionalString (version != null) ("-" + version);
> -  name = pname + versionStr;
> +  name = args.name or "${args.pname}-${args.version}";
> +  executableName = args.pname or args.name;
> +  nameAttrs = lib.filterAttrs (key: value: builtins.elem key ["name" "pname" "version"]) args;

```suggestion
  nameAttrs = lib.filterAttrs (key: value: builtins.elem key [ "name" "pname" "version" ]) args;
```

This is a really odd pattern but I don't see an obvious way of doing it better at first glance either.

Perhaps just simply always pass name to runCommandLocal or, even simpler, don't pass it at all. It's intended to be called with a simple name anyways I think.
