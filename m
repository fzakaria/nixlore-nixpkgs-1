From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: init at 0.3.2-rc.0
Date: Fri, 07 Jun 2024 22:28:32 +0000
Message-ID: <316309.rc1631753512@nixpkgs.nixlore.dev>
In-Reply-To: <316309.rc1631684068@nixpkgs.nixlore.dev>
References: <316309@nixpkgs.nixlore.dev> <316309.rc1631684068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316309#discussion_r1631753512
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +    cp -a $releaseDir/gatewayd $gateway/bin/
> +    cp -a $releaseDir/gateway-cln-extension $gateway/bin/
> +
> +    cp -a $releaseDir/devimint $devimint/bin/
> +  '';
> +
> +  FEDIMINT_BUILD_FORCE_GIT_HASH = gitRev;

Our build system can detect it automatically, but only if `git` is available. If that's OK, I'll just add `git` to `buildInputs`
