From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Wed, 10 Apr 2024 21:32:44 +0000
Message-ID: <295155.rc1560082820@nixpkgs.nixlore.dev>
In-Reply-To: <295155.rc1558866319@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev> <295155.rc1558866319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#discussion_r1560082820
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/setup-hook.sh b/pkgs/by-name/ha/hare/setup-hook.sh
> @@ -1,9 +1,26 @@
> [...]
> +    HAREFLAGS="${HAREFLAGS-} ${hareDefaultFlags[*]}"
> +    export HAREFLAGS
> +    echoCmd 'HAREFLAGS' "$HAREFLAGS"
> +    makeFlagsArray+=(
> +        HARECACHE="$HARECACHE"
> +        HAREFLAGS="$HAREFLAGS"
> +    )
> +    echoCmd 'makeFlagsArray' "${makeFlagsArray[@]}"

my first thought would be to use `makeWrapper` when building hare itself:
```nix
# hare/package.nix:
{ ... }:
stdenv.mkDerivation {
  pname = "hare";
  ...
  nativeBuildInputs = [ makeWrapper ... ];
  postInstall = ''
    wrapProgram $out/bin/hare \
      --add-flags '$NIX_HAREFLAGS'  # quoted so it won't expand at the time we make the program, but hopefully at the time the wrapper is invoked
  '';
};
```

like, don't even create a new derivation for this: just add that `postInstall` to the existing `hare` derivation. if that doesn't fit the bill i would have to look at our `cc` wrapper for inspiration.
