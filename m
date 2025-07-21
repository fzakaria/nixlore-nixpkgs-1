From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] claude-squad: init at 1.0.10
Date: Mon, 21 Jul 2025 01:43:58 +0000
Message-ID: <424155.rc2218059433@nixpkgs.nixlore.dev>
In-Reply-To: <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
References: <424155@nixpkgs.nixlore.dev> <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424155#discussion_r2218059433
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-squad/package.nix b/pkgs/by-name/cl/claude-squad/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    # Prerequisites for claude-squad
> +    tmux # terminal multiplexer for isolated agent sessions
> +    gh # GitHub CLI for git workspace interactions

You should `wrapProgram --prefix PATH: ${lib.makeBinPath [ # these two ]}` in `postInstall`
