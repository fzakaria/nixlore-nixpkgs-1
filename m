From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freelens-bin: init at 1.6.1
Date: Wed, 29 Oct 2025 16:54:20 +0000
Message-ID: <407120.rc2474257600@nixpkgs.nixlore.dev>
In-Reply-To: <407120.patch.a52c90da61a0@nixpkgs.nixlore.dev>
References: <407120@nixpkgs.nixlore.dev> <407120.patch.a52c90da61a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407120#discussion_r2474257600
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens-bin/linux.nix b/pkgs/by-name/fr/freelens-bin/linux.nix
> @@ -0,0 +1,29 @@
> [...]
> +    src
> +    meta
> +    ;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  extraInstallCommands = ''
> +    wrapProgram $out/bin/freelens-bin --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"

I think you replaced this on accident. It should probably be this:


```suggestion
    wrapProgram $out/bin/freelens --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
```
