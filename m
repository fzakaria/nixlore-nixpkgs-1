From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: use finalAttrs and fix version overriding
Date: Mon, 21 Apr 2025 08:24:44 +0000
Message-ID: <400457.rc2052125056@nixpkgs.nixlore.dev>
In-Reply-To: <400457.rc2051950237@nixpkgs.nixlore.dev>
References: <400457@nixpkgs.nixlore.dev> <400457.rc2051950237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400457#discussion_r2052125056
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -184,7 +177,7 @@ goBuild {
>    # replace inaccurate version number with actual release version
>    postPatch = ''
>      substituteInPlace version/version.go \
> -      --replace-fail 0.0.0 '${version}'
> +      --replace-fail 0.0.0 "$version"

> I think there is an effort to move everything under env.

BTW, I happen to author the PRs that guides all Go environment variables through `env` as the final step to allow `__structuredAttrs = true` for `buildGoModule` (#359641 and #359744).

The progress of #359744 is somewhat stucked, and the main challenge is to finding a way to handle `GOFLAGS` in the new interface. Feedbacks are appreciated!
