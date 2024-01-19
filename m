From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 18:26:12 +0000
Message-ID: <281650.rc1459501755@nixpkgs.nixlore.dev>
In-Reply-To: <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1459501755
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  propagateBuildInputs = [
> +    (nerdfonts.override { fonts = [ "NerdFontsSymbolsOnly" ]; })
> +    coreutils
> +    noto-fonts-color-emoji

I fail to see how this package depends on these fonts. Is it because it uses weird unicode characters? I'm not sure they will be reachable by the font system for other packages (like a terminal emulator) if you include it like this.
