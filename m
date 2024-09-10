From: "ThanePatrol" <ThanePatrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: added thrift language server 0.2.1
Date: Tue, 10 Sep 2024 08:41:30 +0000
Message-ID: <340773.rc1751528069@nixpkgs.nixlore.dev>
In-Reply-To: <340773.rc1751389172@nixpkgs.nixlore.dev>
References: <340773@nixpkgs.nixlore.dev> <340773.rc1751389172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340773#discussion_r1751528069
X-GitHub-Login: ThanePatrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thrift-ls/package.nix b/pkgs/by-name/th/thrift-ls/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-Qib/xbTQiR0VpHsCOt5HGkbytaQ0GSCqaHVYFNPYGVs=";
> +  };
> +
> +  vendorHash = "sha256-YoZ2dku84065Ygh9XU6dOwmCkuwX0r8a0Oo8c1HPsS4=";
> +
> +  postInstall = ''
> +    mv $out/bin/thrift-ls $out/bin/thriftls

Renaming the binary to match behavior of upstream. 
If we don't change the name then the binary will work for users with nvim lsp-config
