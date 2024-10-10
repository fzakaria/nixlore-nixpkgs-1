From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Thu, 10 Oct 2024 18:39:48 +0000
Message-ID: <347232.rc1795925305@nixpkgs.nixlore.dev>
In-Reply-To: <347232.rc1792119142@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.rc1792119142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1795925305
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

This is [well documented](https://nix.dev/manual/nix/2.24/language/builtins#builtins-toString). It is also overwhelmingly common in nixpkgs, with [192+ files](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22toString+%5B%22+path%3A%2F%5Epkgs%5C%2F%2F&type=code&p=3) doing the same thing compared to [only 4](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22builtins.concatStringsSep+%5C%22+%5C%22+%5B%22+path%3A%2F%5Epkgs%5C%2F%2F&type=code) following this suggestion (or [~34](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22builtins.concatStringsSep+%5C%22+%5C%22%22+path%3A%2F%5Epkgs%5C%2F%2F&type=code) if we're more vague with the search). I don't see any reason to reimplement the functionality of `toString` when this is the case, as that would be a lot more unintuitive
