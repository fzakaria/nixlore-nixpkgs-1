From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Sun, 10 Dec 2023 10:46:17 +0000
Message-ID: <271071.rc1421726464@nixpkgs.nixlore.dev>
In-Reply-To: <271071.rc1412049720@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.rc1412049720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1421726464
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

> a better fix for this issue would be to adjust wrapType2 to take version + pname without name and _stop passing custom combined names_ everywhere.

EDIT: (emphasis mine)

I can move `name` into `args` as well, but [cases like this](https://github.com/NixOS/nixpkgs/blob/05f1030fa3aa75a7baf72bc016304ef1f647e7fc/pkgs/build-support/appimage/default.nix#L64C7-L64C7) still call for a combined `name`. I'll see what i can do
