From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Sat, 21 Jun 2025 18:58:02 +0000
Message-ID: <417630.rc2160118583@nixpkgs.nixlore.dev>
In-Reply-To: <417630.rc2159583227@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.rc2159583227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2160118583
X-GitHub-Login: dtomvan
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

If it makes it easier I could squash said PR into one but it would probably not aid review clarity for upstream.
