From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactive-resume: init at 4.4.4
Date: Mon, 30 Jun 2025 11:56:26 +0000
Message-ID: <421196.rc2174901039@nixpkgs.nixlore.dev>
In-Reply-To: <421196.rc2174650445@nixpkgs.nixlore.dev>
References: <421196@nixpkgs.nixlore.dev> <421196.rc2174650445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421196#discussion_r2174901039
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reactive-resume/package.nix b/pkgs/by-name/re/reactive-resume/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir --parents "$out"
> +    cp --recursive dist/. "$out"

This is broken - [`install` does not seem to have a way to do the same thing as `cp --recursive`](https://unix.stackexchange.com/q/165463/3645).
