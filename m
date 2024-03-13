From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immersed-vr: add support for darwin
Date: Wed, 13 Mar 2024 21:37:07 +0000
Message-ID: <290893.rc1523946206@nixpkgs.nixlore.dev>
In-Reply-To: <290893.patch.6fc76199dcbc@nixpkgs.nixlore.dev>
References: <290893@nixpkgs.nixlore.dev> <290893.patch.6fc76199dcbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290893#discussion_r1523946206
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
> @@ -1,27 +1,46 @@
> [...]
>    };
>  
> -  extraInstallCommands = ''
> -    mv $out/bin/{${name},${pname}}
> -  '';
> +  src = fetchurl {
> +    inherit (sources.${stdenv.system}) url hash;
> +  };

```suggestion
  src = fetchurl (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}"));
```
