From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Thu, 10 Oct 2024 20:19:19 +0000
Message-ID: <347232.rc1796047995@nixpkgs.nixlore.dev>
In-Reply-To: <347232.rc1792119142@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.rc1792119142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1796047995
X-GitHub-Login: kirillrdy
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

I don't mind either way. I am just adding more info in support of @getchoo 
eg https://nix.dev/manual/nix/2.24/language/derivations 

```
Lists of the previous types are also allowed. They are simply concatenated, separated by spaces.
```

https://github.com/NixOS/nixpkgs/tree/master/maintainers#definition-and-role-of-the-maintainer
as existing maintainer, @sodiboo request should be honored, but we can still have a discussion about choices, pros/cons
