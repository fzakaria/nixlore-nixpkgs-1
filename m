From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-autosuggestions-abbreviations-strategy: init at 1.1.1
Date: Tue, 17 Dec 2024 21:49:58 +0000
Message-ID: <365976.rc1889271947@nixpkgs.nixlore.dev>
In-Reply-To: <365976.patch.0c40b33a4a5b@nixpkgs.nixlore.dev>
References: <365976@nixpkgs.nixlore.dev> <365976.patch.0c40b33a4a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365976#discussion_r1889271947
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix b/pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "83840e5940c0da14ed1e407026b4f26ede18cbf1"; # TODO, CHANGE REV TO 1.1.1 WHEN TAG IS MADE https://github.com/olets/zsh-autosuggestions-abbreviations-strategy/issues/2
> +    hash = "sha256-j2Xx8EWcSRntY7gqK9X1/rn3siZgNdL7ht4CyfAA+yY=";
> +  };
> +
> +  installPhase = ''
> +    install -D ${pname}.zsh $out/share/zsh/${pname}/${pname}.plugin.zsh
> +    install -D ${pname}.zsh $out/share/zsh/${pname}/${pname}.zsh
> +  '';

Do not use `pname` for this. Keep the `pre`/`post` hooks. And from what I remember, the installation directory should be `$out/share/zsh/site-functions`.

```suggestion
  installPhase = ''
    runHook preInstall

    install -D *.zsh "$out/share/zsh/site-functions/"

    runHook postInstall
  '';
```
