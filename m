From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 18:51:48 +0000
Message-ID: <281650.rc1459554187@nixpkgs.nixlore.dev>
In-Reply-To: <281650.rc1459505169@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.rc1459505169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1459554187
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    (nerdfonts.override { fonts = [ "NerdFontsSymbolsOnly" ]; })
> +    coreutils
> +    noto-fonts-color-emoji
> +    gnome.gnome-keyring
> +    libsecret
> +    openvpn
> +    gzip
> +    killall

Considering most of these have already been wrapped into the binary, I don't think they would need to be propagated. Propagating build inputs like this is quite rare when working with compiled languages like rust.

It seems to me like they can be left out altogether, since they are injected into the source code in `postPatch`. Or if nothing else, normal `buildInputs`.
