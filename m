From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprx: init at 2.9.1-unstable-2021-09-21
Date: Fri, 22 Mar 2024 19:34:58 +0000
Message-ID: <293890.rc1536100443@nixpkgs.nixlore.dev>
In-Reply-To: <293890.patch.d2ccd0b5be5e@nixpkgs.nixlore.dev>
References: <293890@nixpkgs.nixlore.dev> <293890.patch.d2ccd0b5be5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293890#discussion_r1536100443
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aprx/package.nix b/pkgs/by-name/ap/aprx/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PhirePhly";
> +    repo = "aprx";
> +    rev = "2c84448fe6d897980234961a87ee4c1d4fad69ec";
> +    sha256 = "sha256-01PB7FaG8GmPm1U15/3g1CfQwdYmf3ThZFdVh2zUAl4=";
> +  };
> +
> +  buildInputs = [ perl ];

If perl is needed for a pre-processor during the build, for example, it should be in nativeBuildInputs. Perl does not provide any header files that I'm aware of, so I think that you need to change this to nativeBuildInputs.
