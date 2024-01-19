From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.derivationOf: init
Date: Fri, 19 Jan 2024 22:07:37 +0000
Message-ID: <281536.rc1459865827@nixpkgs.nixlore.dev>
In-Reply-To: <281536.patch.f9eea5e76a4a@nixpkgs.nixlore.dev>
References: <281536@nixpkgs.nixlore.dev> <281536.patch.f9eea5e76a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281536#discussion_r1459865827
X-GitHub-Login: infinisil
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

Probably better to not just check for a store dir prefix, but rather that the entire string is a store path. Or is there a case where that wouldn't work?
