From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Mon, 09 Jun 2025 04:09:40 +0000
Message-ID: <308395.rc2134998107@nixpkgs.nixlore.dev>
In-Reply-To: <308395.rc2132764273@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev> <308395.rc2132764273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#discussion_r2134998107
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
> @@ -2,196 +2,439 @@
> [...]
> +    let
> +      src = fetchurl args;
> +    in
> +    runCommand "source-cab" { nativeBuildInputs = [ cabextract ]; } ''
> +      cabextract ${src} -d $out
> +    '';
> +
> +  fetchzip' = defaults: args: fetchzip (defaults // args);

wait no, i can't do that at all.

this part is overridable:

https://github.com/NixOS/nixpkgs/blob/0a81508bd9a411b1c08eb241f990912a3ff6f874/pkgs/build-support/fetchzip/default.nix#L8-L14

but this part is just a normal function, not `mkOverridable`:

https://github.com/NixOS/nixpkgs/blob/0a81508bd9a411b1c08eb241f990912a3ff6f874/pkgs/build-support/fetchzip/default.nix#L16-L33

so, what i do here with my `fetchzip'` is the only way to do it i think? `fetchurl` is basically the same, and `fetchzip` is essentially implemented as `fetchurl (defaults // args)` as well.

https://github.com/NixOS/nixpkgs/blob/0a81508bd9a411b1c08eb241f990912a3ff6f874/pkgs/build-support/fetchzip/default.nix#L102
