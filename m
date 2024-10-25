From: "rrrodzilla" <rrrodzilla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Fri, 25 Oct 2024 17:04:49 +0000
Message-ID: <340365.rc1817059261@nixpkgs.nixlore.dev>
In-Reply-To: <340365.rc1807398249@nixpkgs.nixlore.dev>
References: <340365@nixpkgs.nixlore.dev> <340365.rc1807398249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340365#discussion_r1817059261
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

Good question. I was following example code from the docs and I knew nothing about Nix at the time. Now that I've worked with it a bit more that sure looks dumb. I'll get rid of that, but do you think that's what's causing the hangup?
