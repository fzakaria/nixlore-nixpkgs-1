From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] usbip-ssh: init at 0-unstable-2024-10-09
Date: Thu, 27 Feb 2025 22:29:51 +0000
Message-ID: <374864.rc1974427632@nixpkgs.nixlore.dev>
In-Reply-To: <374864.patch.2773177fdfa6@nixpkgs.nixlore.dev>
References: <374864@nixpkgs.nixlore.dev> <374864.patch.2773177fdfa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374864#discussion_r1974427632
X-GitHub-Login: SuperSandro2000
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

We should patch the paths to the binaries in postPatch with substituteInPlace --replace-fail https://github.com/turistu/usbip-ssh/blob/vhub/usbip-ssh#L5-L8
