From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Tue, 18 Mar 2025 13:30:39 +0000
Message-ID: <356174.rc2001055493@nixpkgs.nixlore.dev>
In-Reply-To: <356174.rc2000960115@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev> <356174.rc2000960115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174#discussion_r2001055493
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubernetes-validate/package.nix b/pkgs/by-name/ku/kubernetes-validate/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +      ;
> +  }
> +  ''
> +    mkdir -p $out/bin
> +    for bin in ${lib.getBin kubernetes-validate}/bin/*; do
> +      ln -s ${pythonEnv}/bin/$(basename "$bin") $out/bin/
> +    done
> +  ''

No specific reason. When I moved the package to by-name as suggested, I copied the [pattern from xonsh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/xo/xonsh/package.nix). I guess instead I could just do

```nix
{
  python3,
}:
python3.pkgs.toPythonApplication python3.pkgs.kubernetes-validate
```

in `package.nix`.
