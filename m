From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: init at 0.25.1
Date: Mon, 03 Jun 2024 15:06:45 +0000
Message-ID: <316452.rc1624622746@nixpkgs.nixlore.dev>
In-Reply-To: <316452.patch.cc5a80f5cddf@nixpkgs.nixlore.dev>
References: <316452@nixpkgs.nixlore.dev> <316452.patch.cc5a80f5cddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316452#discussion_r1624622746
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  inherit version;
> +
> +  pname = "stash";
> +
> +  src = fetchurl {
> +    inherit (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}")) url hash;

You shouldn't need to throw an error here since `meta.platforms` will prevent platforms that are unsupported from trying to build this.
```suggestion
    inherit (sources.${stdenv.system}) url hash;
```
