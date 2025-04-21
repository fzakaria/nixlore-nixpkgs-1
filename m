From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: use finalAttrs and fix version overriding
Date: Mon, 21 Apr 2025 08:39:56 +0000
Message-ID: <400457.rc2052138744@nixpkgs.nixlore.dev>
In-Reply-To: <400457.rc2051950237@nixpkgs.nixlore.dev>
References: <400457@nixpkgs.nixlore.dev> <400457.rc2051950237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400457#discussion_r2052138744
X-GitHub-Login: drupol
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

I would use the `${finalAttrs.version}`, many packages are already using that, people are used to it, this is explicit. IMO, using the bash variable is not explicit enough to be propagated as a regular practice.
