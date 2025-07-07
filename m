From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactive-resume: init at 4.4.4
Date: Mon, 07 Jul 2025 14:31:15 +0000
Message-ID: <421196.rc2190279241@nixpkgs.nixlore.dev>
In-Reply-To: <421196.patch.767c2fbf4b69@nixpkgs.nixlore.dev>
References: <421196@nixpkgs.nixlore.dev> <421196.patch.767c2fbf4b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421196#discussion_r2190279241
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reactive-resume/package.nix b/pkgs/by-name/re/reactive-resume/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    nodejs
> +    pnpm.configHook
> +    prisma-engines
> +  ];
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ${util-linux}/bin/script -c "pnpm build" /dev/null

You can use `faketty` instead, see https://github.com/NixOS/nixpkgs/blob/1fd8bada0b6117e6c7eb54aad5813023eed37ccb/pkgs/servers/monitoring/grafana/default.nix#L117
