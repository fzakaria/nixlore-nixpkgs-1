From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apidog: init at 2.6.30
Date: Wed, 20 Nov 2024 15:59:26 +0000
Message-ID: <353724.rc1850584908@nixpkgs.nixlore.dev>
In-Reply-To: <353724.rc1849134164@nixpkgs.nixlore.dev>
References: <353724@nixpkgs.nixlore.dev> <353724.rc1849134164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353724#discussion_r1850584908
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/${pname} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --use-gl=desktop}}"
> +
> +    # Install desktop file if it exists

Before I wasn't handling that case, if it happened. So I just refactored the code to Install the desktop file, if it isn't available it's going to create a new one and store it in ```$out/share/applications/${pname}.desktop```. For the logo If apidog.png is missing, the script generates a fallback icon dynamically with a plain white background and the word "Apidog" in bold black text. Do you think this is a good approach?
