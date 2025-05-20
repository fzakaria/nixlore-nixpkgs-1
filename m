From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 16:43:17 +0000
Message-ID: <405607.rc2098439506@nixpkgs.nixlore.dev>
In-Reply-To: <405607.rc2098349451@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev> <405607.rc2098349451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098439506
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
> @@ -1,11 +1,13 @@
> [...]
> +  php83,
>    nixosTests,
>  }:
>  
> -php.buildComposerProject2 (finalAttrs: {
> +# NOTE: davis does not support php 8.4 yet
> +#       https://github.com/tchapi/davis/issues/195
> +php83.buildComposerProject2 (finalAttrs: {

> `davis` isn't explicitly included in `all-packages.nix` because it is in the `by-name/` tree. What's the right way to handle this?

I cannot say what is correct for nixpkgs. I'd add to `all-packages.nix` since it is overriding packages. But hey. Don't quote me on this. Since I don't know what is 'right' here. Feel free to do nothing in case you find this too confusing. I pointed you to the docs I knew. Which seemed reasonable for me. Adding overrides to `all-packages.nix` is what I used to do. But I may be outdated by now since I'm out of the loop.
