From: "kagehisa" <kagehisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbip-ssh: init at 0-unstable-2024-10-09
Date: Thu, 06 Mar 2025 12:59:43 +0000
Message-ID: <374864.rc1983313685@nixpkgs.nixlore.dev>
In-Reply-To: <374864.rc1974427632@nixpkgs.nixlore.dev>
References: <374864@nixpkgs.nixlore.dev> <374864.rc1974427632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374864#discussion_r1983313685
X-GitHub-Login: kagehisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usbip-ssh/package.nix b/pkgs/by-name/us/usbip-ssh/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "turistu";
> +    repo = "usbip-ssh";
> +    rev = "1b38f2d7854048bf6129ffe992f3c9caa630e377";
> +    hash = "sha256-3kGGMlIMTXnBVLgsZijc0yLbyaZZSDf7lr46mg0viWw=";
> +  };
> +

Unfortunately yes, modprobe, perl and ssh have to be there on the remote station. Using nix-shell or nix run would need nix on the remote station and therefore only increase the number of dependencies.
