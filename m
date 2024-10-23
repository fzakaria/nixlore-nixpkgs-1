From: "rrrodzilla" <rrrodzilla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Wed, 23 Oct 2024 01:37:31 +0000
Message-ID: <340365.rc1811639106@nixpkgs.nixlore.dev>
In-Reply-To: <340365.rc1807398249@nixpkgs.nixlore.dev>
References: <340365@nixpkgs.nixlore.dev> <340365.rc1807398249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340365#discussion_r1811639106
X-GitHub-Login: rrrodzilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autogluon/package.nix b/pkgs/by-name/au/autogluon/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    done
> +  '';
> +
> +  postFixup = ''
> +    for f in $out/bin/*; do
> +      wrapProgram $f --prefix PYTHONPATH : $PYTHONPATH
> +    done
> +  '';

That is correct. It's a Python lib with no binary. See: https://github.com/NixOS/nixpkgs/pull/340011#discussion_r1747459540
