From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Tue, 08 Oct 2024 15:43:27 +0000
Message-ID: <347232.rc1792119142@nixpkgs.nixlore.dev>
In-Reply-To: <347232.patch.9b12b9803339@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.patch.9b12b9803339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1792119142
X-GitHub-Login: sodiboo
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

`toString` of an array? i actually had to test this in `nix repl` now because that looks like it shouldn't be allowed. and indeed, `toString (["a" "b"]) == "a b"`. that's... very unintuitive? please no

```suggestion
    RUSTFLAGS = builtins.concatStringsSep " " (
```
