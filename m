From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: default withCoreText to true on darwin
Date: Tue, 13 May 2025 17:14:56 +0000
Message-ID: <406734.rc2087295983@nixpkgs.nixlore.dev>
In-Reply-To: <406734@nixpkgs.nixlore.dev>
References: <406734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406734#discussion_r2087295983
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18879,7 +18879,9 @@ self: super: with self; {
>  
>    weasel = callPackage ../development/python-modules/weasel { };
>  
> -  weasyprint = callPackage ../development/python-modules/weasyprint { };
> +  weasyprint = callPackage ../development/python-modules/weasyprint {
> +    harfbuzz = pkgs.harfbuzz.override { withCoreText = stdenv.hostPlatform.isDarwin; };

I wondered why `withCoreText` is not enabled by default for darwin and dug out the PR where it was introduced: https://github.com/NixOS/nixpkgs/pull/39502#issuecomment-384417462

I don't understand the reason for not defaulting to it.

Given that this seg fault (I looked into it a while ago without results, too) is rather obscure and not easy to find the fix for, I wonder whether we're better of with defaulting to build harfbuzz `withCoreText` on darwin.
