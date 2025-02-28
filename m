From: "kagehisa" <kagehisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbip-ssh: init at 0-unstable-2024-10-09
Date: Fri, 28 Feb 2025 06:01:02 +0000
Message-ID: <374864.rc1974835332@nixpkgs.nixlore.dev>
In-Reply-To: <374864.rc1974427451@nixpkgs.nixlore.dev>
References: <374864@nixpkgs.nixlore.dev> <374864.rc1974427451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374864#discussion_r1974835332
X-GitHub-Login: kagehisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbip-ssh/package.nix b/pkgs/by-name/us/usbip-ssh/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "usbip-ssh";
> +    rev = "1b38f2d7854048bf6129ffe992f3c9caa630e377";
> +    hash = "sha256-3kGGMlIMTXnBVLgsZijc0yLbyaZZSDf7lr46mg0viWw=";
> +  };
> +
> +  buildInputs = [
> +    perl
> +    openssh

I thought putting `openssh` in  `buildInputs` was the right way to do it based on [the nixpkgs reference manual entry](https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv) regarding stdenv. Using this pkg without ssh would be pretty pointless, or ist here another way to make sure ssh is isntalled alongside this paket?
Edit: It seems I need to add `kmod` to the list, since `modprobe` is absolutely neccessary to run the script
