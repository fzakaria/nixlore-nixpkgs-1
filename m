From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragenix: init at 0-unstable-2024-09-19
Date: Tue, 04 Mar 2025 10:41:04 +0000
Message-ID: <383042.rc1979143621@nixpkgs.nixlore.dev>
In-Reply-To: <383042.rc1979117922@nixpkgs.nixlore.dev>
References: <383042@nixpkgs.nixlore.dev> <383042.rc1979117922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383042#discussion_r1979143621
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ragenix/package.nix b/pkgs/by-name/ra/ragenix/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    set +u # required due to `installShellCompletion`'s implementation
> +    installShellCompletion --bash "$(grep -oP 'RAGENIX_COMPLETIONS_BASH=\K.+' "$buildOut")"
> +    installShellCompletion --zsh  "$(grep -oP 'RAGENIX_COMPLETIONS_ZSH=\K.+'  "$buildOut")"
> +    installShellCompletion --fish "$(grep -oP 'RAGENIX_COMPLETIONS_FISH=\K.+' "$buildOut")"
> +
> +    installManPage docs/ragenix.1
> +  '';
> +

Just tried adding the version check but it fails with
```
> Did not find version 0-unstable-2024-09-19 in the output of the command /nix/store/39magbdkcgb51hfmzw0dsyxvjvn9zizh-ragenix-0-unstable-2024-09-19/bin/ragenix --version
> ragenix 0.1.0
```

Do you think I should change the package's `version` attribute to `0.1.0`? It's what `--version` returns but at the same time on the GitHub repository there are no releases nor tags.
