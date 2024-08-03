From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-changelog: remove usage of mkYarnPackage
Date: Sat, 03 Aug 2024 19:05:48 +0000
Message-ID: <331911.rc1702862472@nixpkgs.nixlore.dev>
In-Reply-To: <331911.patch.04c0c779b7cc@nixpkgs.nixlore.dev>
References: <331911@nixpkgs.nixlore.dev> <331911.patch.04c0c779b7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331911#discussion_r1702862472
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-changelog/package.nix b/pkgs/by-name/au/auto-changelog/package.nix
> @@ -14,12 +19,25 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ git ];
> +
> +  checkPhase = ''
> +    yarn --offline run test -i -g 'compileTemplate'

`runHook {pre,post}Check`.
