From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPgrxExtension: restructure with lib.extendMkDerivation
Date: Sat, 12 Apr 2025 19:09:05 +0000
Message-ID: <394089.rc2040723311@nixpkgs.nixlore.dev>
In-Reply-To: <394089.patch.a628ad3c795b@nixpkgs.nixlore.dev>
References: <394089@nixpkgs.nixlore.dev> <394089.patch.a628ad3c795b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394089#discussion_r2040723311
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
> @@ -47,142 +47,145 @@
> [...]
> +        # This is primarily for Mac or other Nix systems that don't use the nixbld user.
> +        export USER="$(whoami)"
> +        pg_ctl start
> +        createuser --superuser --createdb "$USER" || true
> +        pg_ctl stop
> +      '';
> +
> +      finalArgs = {

Can we remove the `finalArgs = ` thing?

Just doing:

```
let
  other stuff
in
{
  (previously finalArgs)
}
```

should do it, right?
