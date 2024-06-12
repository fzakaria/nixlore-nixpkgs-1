From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Wed, 12 Jun 2024 13:29:42 +0000
Message-ID: <316248.rc1636468561@nixpkgs.nixlore.dev>
In-Reply-To: <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1636468561
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +  inherit pname version src;
> +  pyproject = true;
> +
> +  # The custom hook tries to run `npm install` in `buildPhase`.
> +  # We don't have to worry, as nodejs depedencies are managed by `frontend` drv.
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '[tool.hatch.build.hooks.custom]' "" \

We can use `env.HATCH_BUILD_NO_HOOKS = true;` instead.
https://hatch.pypa.io/1.9/cli/reference/#hatch-build
