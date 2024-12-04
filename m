From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-lfs: fix build on darwin
Date: Wed, 04 Dec 2024 22:56:01 +0000
Message-ID: <361797.rc1870388267@nixpkgs.nixlore.dev>
In-Reply-To: <361797.rc1870062396@nixpkgs.nixlore.dev>
References: <361797@nixpkgs.nixlore.dev> <361797.rc1870062396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361797#discussion_r1870388267
X-GitHub-Login: GaetanLepage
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

Yes, it is recommended over `passthru.tests.testVersion` in the docs.
