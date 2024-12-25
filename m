From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Wed, 25 Dec 2024 04:16:11 +0000
Message-ID: <367248.rc1897090050@nixpkgs.nixlore.dev>
In-Reply-To: <367248.patch.f651ab9b7b13@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.patch.f651ab9b7b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1897090050
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin (
> +    with darwin.apple_sdk.frameworks; "-F${CoreFoundation}/Library/Frameworks"
> +  );
> +
> +  configurePhase = ''
> +    substituteInPlace admin/wrapper.sh --replace '%%OUT%%' $out
> +    substituteInPlace admin/wrapper.sh --replace '%%PYTHONHOME%%' ${python3Env}

`--replace` is deprecated (plus, you could always use `--subst-var(-by)`)
```suggestion
    substituteInPlace admin/wrapper.sh \
      --subst-var out \
      --subst-var-by PYTHONHOME ${python3Env}
```
