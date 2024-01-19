From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 20:43:12 +0000
Message-ID: <281650.rc1459737389@nixpkgs.nixlore.dev>
In-Reply-To: <281650.rc1459505169@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.rc1459505169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1459737389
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

Could you try testing it without putting it into `buildInputs` as well? They don't seem to be needed in `$PATH` since you patch the absolute paths into the source, and there's no reason to keep them in `buildInputs` unless they are needed as libraries. They are already implicitly dependencies of the derivation when you include them with `${...}` through a mechanism called [string context](https://shealevy.com/blog/2018/08/05/understanding-nixs-string-context/)

bintools `strings result/bin/htb-toolkit` when built without these listed in `buildInputs` seem to suggest the same thing.
