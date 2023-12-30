From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Sat, 30 Dec 2023 04:52:35 +0000
Message-ID: <277459.rc1438471421@nixpkgs.nixlore.dev>
In-Reply-To: <277459.rc1438466041@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.rc1438466041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438471421
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  # WEBKIT_DISABLE_COMPOSITING_MODE essential in NVIDIA + compositor https://github.com/NixOS/nixpkgs/issues/212064#issuecomment-1400202079
> +  postFixup = ''
> +    wrapProgram "$out/bin/treedome" \
> +      --set WEBKIT_DISABLE_COMPOSITING_MODE 1

I've tested it without the environment variable on my machine, running Hyprland on an AMD RX 5700, and I didn't notice any rendering issues. Granted, I didn't check past the initial "open/create/settings" landing page - does the issue occur past that point?
