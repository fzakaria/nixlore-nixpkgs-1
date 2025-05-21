From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppfront: init at 0.8.1
Date: Wed, 21 May 2025 06:39:45 +0000
Message-ID: <409126.rc2099477955@nixpkgs.nixlore.dev>
In-Reply-To: <409126.patch.869ae7345f03@nixpkgs.nixlore.dev>
References: <409126@nixpkgs.nixlore.dev> <409126.patch.869ae7345f03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409126#discussion_r2099477955
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppfront/package.nix b/pkgs/by-name/cp/cppfront/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +      postInstall = ''
> +        installBin pure2-hello
> +      '';
> +
> +      doInstallCheck = true;
> +      postInstallCheck = ''
> +        $out/bin/pure2-hello | grep '^Hello \[world\]$' > /dev/null
> +      '';

I think this can be moved to `checkPhase` to ensure that it blocks the build. Sometimes people don't pay attention to `passthru.tests`, so we are moving more cheap tests into the derivation, like version check.
