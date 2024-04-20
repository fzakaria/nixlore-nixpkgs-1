From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 20 Apr 2024 17:50:16 +0000
Message-ID: <294504.rc1573354804@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1573339414@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1573339414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1573354804
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
> @@ -65,7 +65,7 @@ buildPythonPackage rec {
>      "psycopg2"
>    ];
>  
> -  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ buildPackages.postgresql ];
> +  disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [ buildPackages.libpq ];

> Maybe instead of symlinking `lib` and `dev` to `libpq` we could copy them and then patch all references like `postgresql.lib` -> `$out` and `postgresql.dev` -> `$dev`. But that's even more hacky and I'm not sure if it's worth the extra complexity. Just putting it out there.

Right, I thought about that, too, but don't think it's worth the additional complexity.

> It's only a full postgres package at build time. If you only reference a binary cached `libpq`, it won't actually download any postgresql server binaries (unless there are some leftover `bin` references in `dev` and `lib`?).

Not from lib\*, but certainly from dev, because pg_config points at bin, too. So yes, only at build time. That's not really my point with "using as a server package", though. I understand the reason why `postgresql` is still at v15, and not at v16, as to be that people use this in their nixos modules / services - and they shouldn't suddenly need to upgrade their database. Of course, users should ideally pin specific versions of postgresql instead.. but I guess many just use the default attribute.

Now you could run your service/module with the `libpq` package, too, because it contains the same things. But I guess that chance is significantly lower, because of the name.

---

\* provenly so, btw:

```nix
    outputChecks.lib = {
      disallowedReferences = [ "out" "dev" "doc" "man" ];
```
