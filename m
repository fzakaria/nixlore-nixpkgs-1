From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Fri, 11 Oct 2024 07:32:28 +0000
Message-ID: <347825.rc1796544630@nixpkgs.nixlore.dev>
In-Reply-To: <347825.patch.3bbabb4932e2@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev> <347825.patch.3bbabb4932e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#discussion_r1796544630
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +      export HOME=$(mktemp -d)
> +      yarn config set enableTelemetry 0
> +      yarn config set cacheFolder $out
> +      yarn config set --json supportedArchitectures "$SUPPORTED_ARCHITECTURES"
> +      yarn
> +    '';
> +
> +    installPhase = ''

We should run the pre/post hooks here as well.
