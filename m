From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Wed, 19 Mar 2025 00:16:46 +0000
Message-ID: <356174.rc2002187790@nixpkgs.nixlore.dev>
In-Reply-To: <356174.rc2000960115@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev> <356174.rc2000960115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174#discussion_r2002187790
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

I went the `toPythonApplication` route using your suggestion, hoping that the pollution will be fixed at some point.
