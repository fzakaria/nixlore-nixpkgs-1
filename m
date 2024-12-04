From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-lfs: fix build on darwin
Date: Wed, 04 Dec 2024 18:29:59 +0000
Message-ID: <361797.rc1870082932@nixpkgs.nixlore.dev>
In-Reply-To: <361797.rc1870062396@nixpkgs.nixlore.dev>
References: <361797@nixpkgs.nixlore.dev> <361797.rc1870062396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361797#discussion_r1870082932
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-lfs/package.nix b/pkgs/by-name/gi/git-lfs/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +        --zsh <($out/bin/git-lfs completion zsh)
> +    '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;

Install checks are run as part of `nix-build`, so they are harder to miss than passthru tests.
