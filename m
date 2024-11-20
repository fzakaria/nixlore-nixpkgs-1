From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copacetic: init at 0.9.0
Date: Wed, 20 Nov 2024 09:01:45 +0000
Message-ID: <357407.rc1849891538@nixpkgs.nixlore.dev>
In-Reply-To: <357407.patch.08239ae70716@nixpkgs.nixlore.dev>
References: <357407@nixpkgs.nixlore.dev> <357407.patch.08239ae70716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357407#discussion_r1849891538
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copacetic/package.nix b/pkgs/by-name/co/copacetic/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      --fish <($out/bin/copa completion fish) \
> +      --zsh <($out/bin/copa completion zsh)
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +  passthru.tests.version = testers.testVersion {
> +    package = copacetic;
> +    command = "copa --version";

This is not needed, as it's the default behaviour for `testVersion`
