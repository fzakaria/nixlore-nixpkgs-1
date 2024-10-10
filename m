From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.3.5
Date: Thu, 10 Oct 2024 15:24:26 +0000
Message-ID: <347640.rc1795672202@nixpkgs.nixlore.dev>
In-Reply-To: <347640.rc1795532089@nixpkgs.nixlore.dev>
References: <347640@nixpkgs.nixlore.dev> <347640.rc1795532089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347640#discussion_r1795672202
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

I am not sure what you mean in this case, would `git-dummy` still be available in the user's `PATH`? `git-sim` itself doesn't need `git-dummy` in its `PATH`, it only uses it for tests, and even then it uses it as a module which is covered by `dependencies`.
