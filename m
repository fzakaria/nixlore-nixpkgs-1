From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Sat, 19 Oct 2024 16:03:12 +0000
Message-ID: <340365.rc1807398249@nixpkgs.nixlore.dev>
In-Reply-To: <340365.patch.78a71fc6deb8@nixpkgs.nixlore.dev>
References: <340365@nixpkgs.nixlore.dev> <340365.patch.78a71fc6deb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340365#discussion_r1807398249
X-GitHub-Login: FliegendeWurst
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

There are no files in `$out/bin`?
