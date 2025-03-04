From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragenix: init at 0-unstable-2024-09-19
Date: Tue, 04 Mar 2025 10:52:43 +0000
Message-ID: <383042.rc1979161333@nixpkgs.nixlore.dev>
In-Reply-To: <383042.rc1979117922@nixpkgs.nixlore.dev>
References: <383042@nixpkgs.nixlore.dev> <383042.rc1979117922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383042#discussion_r1979161333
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

Also for the same reason I'm not sure if `updateScript` would work, I've tried running `nix-update ragenix` in my local `nixpkgs` and it fails, instead `nix-update ragenix --version=branch` (which should update to the latest commit on the default branch seems to work).
