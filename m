From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration-ng: fix clippy issues and run clippy in drv
Date: Wed, 11 Dec 2024 09:12:37 +0000
Message-ID: <363912.rc1879667200@nixpkgs.nixlore.dev>
In-Reply-To: <363912.rc1878226762@nixpkgs.nixlore.dev>
References: <363912@nixpkgs.nixlore.dev> <363912.rc1878226762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363912#discussion_r1879667200
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/package.nix b/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
> @@ -22,6 +24,15 @@ rustPlatform.buildRustPackage {
> [...]
>  
> +  nativeCheckInputs = [
> +    clippy
> +  ];
> +
> +  preCheck = ''
> +    echo "Running clippy..."
> +    ${lib.getExe cargo} clippy -- -Dwarnings

Fixed!
