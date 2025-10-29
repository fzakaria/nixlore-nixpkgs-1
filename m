From: "skwig" <skwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freelens-bin: init at 1.6.1
Date: Wed, 29 Oct 2025 20:17:34 +0000
Message-ID: <407120.rc2475263436@nixpkgs.nixlore.dev>
In-Reply-To: <407120.rc2474257600@nixpkgs.nixlore.dev>
References: <407120@nixpkgs.nixlore.dev> <407120.rc2474257600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407120#discussion_r2475263436
X-GitHub-Login: skwig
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

`appimageTools.wrapType2` actually produces a binary at `$out/bin/${pname}`, so `$out/bin/freelens-bin` was correct. But that would make the final binary be `freelens-bin`. I've fixed it with a `mv` beforehand, so the final binary can stay as `freelens` and the `.desktop` file can also stay as-is.
