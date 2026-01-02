From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] highscore: init at 0-unstable-2026-01-01
Date: Fri, 02 Jan 2026 17:13:34 +0000
Message-ID: <368431.rc2658092288@nixpkgs.nixlore.dev>
In-Reply-To: <368431.patch.6911b31b92e6@nixpkgs.nixlore.dev>
References: <368431@nixpkgs.nixlore.dev> <368431.patch.6911b31b92e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368431#discussion_r2658092288
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highscore-unwrapped/package.nix b/pkgs/by-name/hi/highscore-unwrapped/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace meson.build --replace-fail \
> +      "run_command('git', 'rev-parse', '--short', 'HEAD').stdout().strip()" \
> +      "'${finalAttrs.src.rev}'"
> +
> +    # Force us to patch out Config.CORES_DIR

Why not make it part of the patch too?
