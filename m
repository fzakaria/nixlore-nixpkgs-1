From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustPlatform.fetchCargoTarball: support pname+version
Date: Thu, 05 Sep 2024 15:38:14 +0000
Message-ID: <332975.rc1745778620@nixpkgs.nixlore.dev>
In-Reply-To: <332975.patch.3207bc223748@nixpkgs.nixlore.dev>
References: <332975@nixpkgs.nixlore.dev> <332975.patch.3207bc223748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332975#discussion_r1745778620
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> @@ -1,116 +1,150 @@
> [...]
> +  cargoUpdateHook ? "",
> +  nativeBuildInputs ? [ ],
> +  ...
> +}@args:
> +# `name` should be mutually exclusive with `pname`
> +assert args ? pname -> !(args ? name);
> +# `pname` should only be provided with `version` (and vice versa)
> +assert args ? pname == args ? version;

Comments are good but user-facing errors are better.

```suggestion
# 
assert lib.assertMsg (args ? pname -> !(args ? name)) "Both `name` and `pname` are supplied; please supply only one";

assert lib.assertMsg (args ? pname == args ? version) "If `pname` is specified, `version` must be also, and vice versa";
```
