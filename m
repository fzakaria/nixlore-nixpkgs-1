From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rp: init at 2.1.4
Date: Wed, 19 Mar 2025 18:58:31 +0000
Message-ID: <390159.rc2004062966@nixpkgs.nixlore.dev>
In-Reply-To: <390159.patch.e9682d939c08@nixpkgs.nixlore.dev>
References: <390159@nixpkgs.nixlore.dev> <390159.patch.e9682d939c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390159#discussion_r2004062966
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rp/package.nix b/pkgs/by-name/rp/rp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-lkyuV+yC3NTsdipyJkoxgh1N8/+15N15nQpjItUgyb0=";
> +  };
> +  sourceRoot = "${src.name}/src";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp rp-${if stdenv.isDarwin then "osx" else "lin"} $out/bin/rp
> +  '';

This works, but I would have written it like this:

```suggestion
  installPhase = let
    binname = if stdenv.isDarwin
      then "rp-osx"
      else "rp-lin";
  in ''
    mkdir -p $out/bin
    cp ${binname} $out/bin/rp
  '';
```
