From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.3.5
Date: Sun, 03 Nov 2024 18:25:48 +0000
Message-ID: <347640.rc1827038426@nixpkgs.nixlore.dev>
In-Reply-To: <347640.rc1795532089@nixpkgs.nixlore.dev>
References: <347640@nixpkgs.nixlore.dev> <347640.rc1795532089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347640#discussion_r1827038426
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-sim/default.nix b/pkgs/development/python-modules/git-sim/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  postInstall = ''
> +    for shell in bash fish zsh; do
> +      $out/bin/git-sim --show-completion $shell > git-sim.$shell
> +      installShellCompletion git-sim.$shell
> +    done
> +
> +    ln -s ${git-dummy}/bin/git-dummy $out/bin/

It was to honour upstream's expectation that installing `git-sim` includes `git-dummy`
