From: "mrgiles" <mrgiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Fri, 06 Dec 2024 06:22:21 +0000
Message-ID: <357718.rc1872662796@nixpkgs.nixlore.dev>
In-Reply-To: <357718.rc1867543624@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.rc1867543624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1872662796
X-GitHub-Login: mrgiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "-w"
> +    "-X github.com/cloudquery/cloudquery/cli/cmd.Version=${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/cloudquery
> +    rm $out/bin/gen
> +  '';

The shell completions work fine. Thanks!
