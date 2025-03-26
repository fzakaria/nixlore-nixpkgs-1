From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yay: init at 12.4.2
Date: Wed, 26 Mar 2025 19:24:00 +0000
Message-ID: <390689.rc2014862004@nixpkgs.nixlore.dev>
In-Reply-To: <390689.patch.56d31751e3b8@nixpkgs.nixlore.dev>
References: <390689@nixpkgs.nixlore.dev> <390689.patch.56d31751e3b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390689#discussion_r2014862004
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yay/package.nix b/pkgs/by-name/ya/yay/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  postInstall = ''
> +    installManPage doc/yay.8
> +    installShellCompletion --name yay.bash --bash completions/bash
> +    installShellCompletion --name yay.fish --fish completions/fish
> +    installShellCompletion --name _yay --zsh completions/zsh

These should be conditional.

https://github.com/NixOS/nixpkgs/blob/e3488d0458aa555434a10fd8b732545ef97ffc03/pkgs/development/python-modules/patool/default.nix#L64
