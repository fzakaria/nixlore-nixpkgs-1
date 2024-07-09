From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Tue, 09 Jul 2024 09:04:56 +0000
Message-ID: <322573.rc1670078075@nixpkgs.nixlore.dev>
In-Reply-To: <322573.patch.5c5b65579976@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.patch.5c5b65579976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1670078075
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    xorg.libX11
> +  ] ++ lib.optional stdenv.isLinux autoPatchelfHook;
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    pnpm_9.configHook
> +    makeWrapper
> +    autoPatchelfHook

It'd be nice to put a comment explaining this. IIRC there was a comment here in one of the revisions of the PR.

P.S The issue with that dependency which requires `patchelf` is also causing the build to fail on platforms other then `x86_64-linux` - which warrants a `meta.platforms` line. Please mention that in the comment here, or near the `meta.platformts` line.
