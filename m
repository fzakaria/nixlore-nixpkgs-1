From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop(aarch64-linux): 7.36.0 -> 7.46.0-1 from COPR
Date: Sat, 22 Feb 2025 09:12:08 +0000
Message-ID: <384032.rc1966478917@nixpkgs.nixlore.dev>
In-Reply-To: <384032.rc1966460468@nixpkgs.nixlore.dev>
References: <384032@nixpkgs.nixlore.dev> <384032.rc1966460468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384032#discussion_r1966478917
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/signal-desktop-aarch64.nix b/pkgs/by-name/si/signal-desktop/signal-desktop-aarch64.nix
> @@ -1,8 +1,16 @@
> [...]
> -  version = "7.36.0";
> -  url = "https://github.com/0mniteck/Signal-Desktop-Mobian/raw/${version}/builds/release/signal-desktop_${version}_arm64.deb";
> -  hash = "sha256-nmAqFDw35pdZg5tiq9MUlqXnbRLRkSOX9SWhccnE2Xw=";
> +  libdir = "usr/lib64/${pname}";
> +  bindir = "usr/bin";
> +  extractPkg = ''
> +    mkdir -p $out
> +    rpm2cpio $downloadedFile | cpio -imvdD"$out"

Done
