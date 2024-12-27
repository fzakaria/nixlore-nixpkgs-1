From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 02:13:40 +0000
Message-ID: <368404.rc1898190518@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898169478@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898169478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898190518
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    mkdir -p "$terminfo/share"
> +    mv "$out/share/terminfo" "$terminfo/share/terminfo"
> +    ln -sf "$terminfo/share/terminfo" "$out/share/terminfo"
> +
> +    mkdir -p "$shell_integration"
> +    mv "$out/share/ghostty/shell-integration" "$shell_integration/shell-integration"
> +    ln -sf "$shell_integration/shell-integration" "$out/share/ghostty/shell-integration"
> +

The shell integration is broken out into a separate package for the same reason as terminfo is - so that you can install the shell integration files onto a headless system without dragging in GTK and everything else that Ghostty needs.
