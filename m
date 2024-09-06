From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Fri, 06 Sep 2024 07:32:56 +0000
Message-ID: <321599.rc1746640192@nixpkgs.nixlore.dev>
In-Reply-To: <321599.rc1746577920@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.rc1746577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1746640192
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    + ''
> +      mkdir temp
> +      cp $out/bin/bleep temp/bleep
> +      PATH="./temp:$PATH"
> +
> +      installShellCompletion --cmd bleep \
> +        --bash <(bleep install-tab-completions-bash --stdout) \
> +        --zsh <(bleep install-tab-completions-zsh --stdout) \

Also needs `bleep` in `$PATH`
```suggestion
      export PATH=$PATH:$out/bin
      installShellCompletion --cmd bleep \
        --bash <(bleep install-tab-completions-bash --stdout) \
        --zsh <(bleep install-tab-completions-zsh --stdout) \
```
