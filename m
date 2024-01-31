From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.derivationOf: init
Date: Wed, 31 Jan 2024 21:36:32 +0000
Message-ID: <281536.rc1473493290@nixpkgs.nixlore.dev>
In-Reply-To: <281536.rc1459865827@nixpkgs.nixlore.dev>
References: <281536@nixpkgs.nixlore.dev> <281536.rc1459865827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281536#discussion_r1473493290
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

What's the use case for this?
