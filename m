From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Fri, 20 Jun 2025 19:56:34 +0000
Message-ID: <417630.rc2159587391@nixpkgs.nixlore.dev>
In-Reply-To: <417630.rc2159583227@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.rc2159583227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2159587391
X-GitHub-Login: mhemeryck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr-cli/package.nix b/pkgs/by-name/st/structurizr-cli/package.nix
> @@ -24,9 +24,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    patches = [
> -    (fetchpatch2 {
> -      url = "https://patch-diff.githubusercontent.com/raw/structurizr/cli/pull/175.patch";
> -      hash = "sha256-Ut9Rma54vb9UYtvHiCf8LI9i3trlCa45/60sRyKdPnQ=";
> +    # Use `gradle-application-plugin` to generate scripts and dist zip instead of in-house launch script
> +    # PR at https://github.com/structurizr/cli/pull/175
> +    (fetchpatch {
> +      url = "https://github.com/structurizr/cli/compare/v2025.05.28...1a11940d089a8d70d6e298660c6f5db638cc8d00.patch";

What's the best way of doing that? Squash the commits and use that commit? Put the patch on a separate gist? Just add the patch as a file as part of this folder?
