From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Wed, 20 Nov 2024 18:22:57 +0000
Message-ID: <350645.rc1850792163@nixpkgs.nixlore.dev>
In-Reply-To: <350645.rc1850777214@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.rc1850777214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1850792163
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pds/package.nix b/pkgs/by-name/pd/pds/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  };
> +
> +  sourceRoot = "${src.name}/service";
> +
> +  npmDepsHash = "sha256-uQKhODaVHLj+JEq6LYiJ/zXuu7kDCLmpxOs/VCc0GqQ=";
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

This is temporary anyway, 0.4.70 should have bumped dependencies to use `pnpm` hooks
