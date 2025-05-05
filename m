From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Mon, 05 May 2025 04:46:33 +0000
Message-ID: <403580.rc2072837951@nixpkgs.nixlore.dev>
In-Reply-To: <403580.patch.cc15e8e46a43@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev> <403580.patch.cc15e8e46a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#discussion_r2072837951
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-tab-completion/package.nix b/pkgs/by-name/fz/fzf-tab-completion/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cd ..
> +    install -Dt $out/bin/ readline/bin/rl_custom_complete
> +    install -Dt $out/share/fzf-tab-completion \
> +      bash/fzf-bash-completion.sh \
> +      node/fzf-node-completion.js \
> +      python/fzf_python_completion.py \
> +      zsh/fzf-zsh-completion.sh
> +    cd $OLDPWD

suggestion: use pushd and popd?
