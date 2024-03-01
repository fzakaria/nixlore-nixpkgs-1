From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.derivationOf: init
Date: Fri, 01 Mar 2024 12:57:49 +0000
Message-ID: <281536.rc1508951337@nixpkgs.nixlore.dev>
In-Reply-To: <281536.rc1459865827@nixpkgs.nixlore.dev>
References: <281536@nixpkgs.nixlore.dev> <281536.rc1459865827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281536#discussion_r1508951337
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1320,4 +1355,44 @@ rec {
> [...]
> +      ctx = builtins.getContext outputString;
> +      items = attrsToList ctx;
> +      drv = (head items).name;
> +      group = (head items).value;
> +      drvAsSource = builtins.appendContext drv { ${drv} = { path = true; }; };
> +    in
> +      throwIf (! hasPrefix builtins.storeDir outputString)
> +        "lib.derivationOf: To retrieve the derivation of an output, the passed string must reference a store path. The passed string does not reference a store path."

A problem with derivations that output a single file is that they can not be updated to contain anything else, such as a `nix-support` directory, or auxiliary files that need to reference the original thing. These would be breaking changes.

However, if functions such as `writeScript` could return a subpath in a store path, that frees up the store path for such new files in the future.

It also solves this annoyance:
- https://github.com/NixOS/nixpkgs/issues/147769
