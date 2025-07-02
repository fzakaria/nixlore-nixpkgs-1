From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Wed, 02 Jul 2025 23:07:23 +0000
Message-ID: <420437.rc2181125332@nixpkgs.nixlore.dev>
In-Reply-To: <420437.rc2177756430@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.rc2177756430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2181125332
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wacz/default.nix b/pkgs/development/python-modules/wacz/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "pytest-runner" ""
> +  '';
> +
> +  # Upstream appears to attempt to pin transitive dependencies (typer, click)
> +  # to work around package conflicts.

Like the one above, I can just shorten it to only include the package names or remove it altogether.
