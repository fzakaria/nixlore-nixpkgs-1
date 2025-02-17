From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Mon, 17 Feb 2025 07:30:22 +0000
Message-ID: <382594.rc1957738913@nixpkgs.nixlore.dev>
In-Reply-To: <382594.r2620229133@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev> <382594.r2620229133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#discussion_r1957738913
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi-language-python/package.nix b/pkgs/by-name/pu/pulumi-language-python/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  buildGoModule,
> +  pulumi,
> +  bash,
> +  python3,
> +}:
> +# buildGoModule does not support finalAttrs :(
> +lib.fix (
> +  self:

What's the benefit of `lib.fix` vs just `rec`?

This creates huge diff. Also, I'd hope that without that change in all the pulumi-packages, git could recognize the rename and not treat it as removal and addition.
