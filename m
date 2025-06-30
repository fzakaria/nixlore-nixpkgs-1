From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactive-resume: init at 4.4.4
Date: Mon, 30 Jun 2025 11:27:44 +0000
Message-ID: <421196.rc2174850607@nixpkgs.nixlore.dev>
In-Reply-To: <421196.rc2174660217@nixpkgs.nixlore.dev>
References: <421196@nixpkgs.nixlore.dev> <421196.rc2174660217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421196#discussion_r2174850607
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reactive-resume/package.nix b/pkgs/by-name/re/reactive-resume/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    nodejs
> +    pnpm.configHook
> +    prisma-engines
> +  ];
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ${util-linux}/bin/script -c "pnpm build" /dev/null

See description - `pnpm build` crashes without it.
