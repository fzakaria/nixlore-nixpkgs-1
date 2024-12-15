From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Sun, 15 Dec 2024 12:18:21 +0000
Message-ID: <347825.rc1885684623@nixpkgs.nixlore.dev>
In-Reply-To: <347825.rc1885646135@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev> <347825.rc1885646135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#discussion_r1885684623
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      export HOME=$(mktemp -d)
> +      yarn config set enableTelemetry 0
> +      yarn config set cacheFolder $out
> +      yarn config set --json supportedArchitectures "$SUPPORTED_ARCHITECTURES"
> +      yarn

The solution would be to use `fetchYarnDeps` but we can't since it doesn't support v2/berry lockfiles yet. So i guess the best workaround we have is to set the output hash conditionally, at least this is what is done in the grafana build which also does that.

I guess this will make updates a bit more tedious, but we probably have no other choice.
