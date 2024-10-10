From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Thu, 10 Oct 2024 20:50:23 +0000
Message-ID: <347232.rc1796078498@nixpkgs.nixlore.dev>
In-Reply-To: <347232.rc1792119142@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.rc1792119142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1796078498
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -38,56 +47,76 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    install -Dm0644 resources/niri.desktop -t $out/share/wayland-sessions
> -    install -Dm0644 resources/niri-portals.conf -t $out/share/xdg-desktop-portal
> -    install -Dm0644 resources/niri{-shutdown.target,.service} -t $out/share/systemd/user
> -  '';
> +  env = {
> +    # Force linking with libEGL and libwayland-client
> +    # so they can be discovered by `dlopen()`
> +    RUSTFLAGS = toString (

> or whether we can just add the more explicit concatStringsSep and get this PR merged

I'm a bit confused as to why this would be a blocker? These are functionally identical, and as noted [in the contributing guide](https://github.com/NixOS/nixpkgs/blob/b53cf65876d5b5dd6fc8d0df3f3f3f185fee164a/CONTRIBUTING.md#how-to-review-pull-requests):

> If you find anything related that could be improved but is not immediately required for acceptance [...] please remember not to make such additional considerations a blocker

If anyone believes there are problems with this practice and would like to discuss it, I'd recommend taking the guide's suggestion of opening a tracking issue -- especially with how it seems `toString` is the default tree-wide
