From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-fcitx5: 0-unstable-2025-03-22 -> 0-unstable-2025-05-16
Date: Sun, 18 May 2025 14:11:02 +0000
Message-ID: <408205.rc2094537530@nixpkgs.nixlore.dev>
In-Reply-To: <408205.patch.b485c52e8f98@nixpkgs.nixlore.dev>
References: <408205@nixpkgs.nixlore.dev> <408205.patch.b485c52e8f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408205#discussion_r2094537530
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-fcitx5/package.nix b/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
> @@ -3,27 +3,36 @@
> [...]
> -    runHook postInstall
> -  '';
> +  installPhase =
> +    ''
> +      runHook preInstall
> +    ''
> +    + lib.optionalString withRoundedCorners ''
> +      find src -name theme.conf -exec sed -i 's/# Image=panel.svg/Image=panel.svg/' {} +

And `# Image=highlight.svg`
