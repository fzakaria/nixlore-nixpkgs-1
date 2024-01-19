From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 18:39:03 +0000
Message-ID: <281650.rc1459531015@nixpkgs.nixlore.dev>
In-Reply-To: <281650.rc1459505169@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.rc1459505169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1459531015
X-GitHub-Login: D3vil0p3r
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

If `propagatedBuildInputs` allows to generate binaries of these dependencies, their binaries are all used except for gnome-keyring. I will move it to `buildInputs`. The other ones are needed due to:
* coreutils for **base64** binary
* libsecret for **secret-tool** binary
* openvpn for **openvpn** binary
* gzip for **gunzip** binary
* killall for **killall** binary
