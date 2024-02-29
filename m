From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cosh: init at unstable-2024-01-27
Date: Thu, 29 Feb 2024 22:05:00 +0000
Message-ID: <290513.rc1508247322@nixpkgs.nixlore.dev>
In-Reply-To: <290513.rc1503734819@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev> <290513.rc1503734819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513#discussion_r1508247322
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    runHook preBuild
> +    make prefix=$out all
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make prefix=$out install

this is a bug in the upstream, not in nix. previously it would simply fail if the dotfiles were not present. i'll try updating via unstableGitUpdater, i think it got fixed.
