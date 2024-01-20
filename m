From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.derivationOf: init
Date: Sat, 20 Jan 2024 11:03:14 +0000
Message-ID: <281536.rc1460373555@nixpkgs.nixlore.dev>
In-Reply-To: <281536.rc1459865827@nixpkgs.nixlore.dev>
References: <281536@nixpkgs.nixlore.dev> <281536.rc1459865827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281536#discussion_r1460373555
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

It would break `derivationOf (getExe foo)`.

We'd not be able to let `writeScript` return a proper package with a `bin` directory (e.g. `let script = mkDerivation ...; in script // { outPath = lib.getExe script; }`) and then pass that to `derivationOf`.
