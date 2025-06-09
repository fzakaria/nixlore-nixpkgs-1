From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Mon, 09 Jun 2025 04:30:44 +0000
Message-ID: <308395.rc2135011808@nixpkgs.nixlore.dev>
In-Reply-To: <308395.rc2132764823@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.rc2132764823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2135011808
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
> @@ -2,196 +2,439 @@
> [...]
> +  fetchcab =
> +    args:
> +    let
> +      src = fetchurl args;
> +    in
> +    runCommand "source-cab" { nativeBuildInputs = [ cabextract ]; } ''
> +      cabextract ${src} -d $out
> +    '';

something like this would be the "most proper" way to do it, using just args of `fetchurl`:

```nix
fetchcab =
  {
    nativeBuildInputs ? [ ],
    postFetch ? "",
    ...
  }@args:
  fetchurl (
    {
      recursiveHash = true;
    }
    // args
    // {
      nativeBuildInputs = [ cabextract ] ++ nativeBuildInputs;
      postFetch = ''
        tmp=$(mktemp)
        mv $out $tmp
        cabextract $tmp -d $out
        ${postFetch}
      '';
    }
  );
```

Or something like that, which is slightly dirtier and shorter but is basically equivalent:

```nix
fetchcab =
  args:
  fetchurl (
    {
      recursiveHash = true;
      nativeBuildInputs = [ cabextract ];
      postFetch = ''
        tmp=$(mktemp)
        mv $out $tmp
        cabextract $tmp -d $out
      '';
    }
    // args
  );
```

But i'm not convinced these are any better than:

```nix
fetchcab =
  args:
  runCommand "source-cab" { nativeBuildInputs = [ cabextract ]; } ''
    cabextract ${fetchurl args} -d $out
  '';
```

It's so beautiful and simple as-is. I like what i came up with. I guess it adds +1 derivation? But it's way simpler.
