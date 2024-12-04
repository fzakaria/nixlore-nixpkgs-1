From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Wed, 04 Dec 2024 07:17:52 +0000
Message-ID: <357718.rc1868835692@nixpkgs.nixlore.dev>
In-Reply-To: <357718.rc1867543624@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.rc1867543624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1868835692
X-GitHub-Login: Aleksanaa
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

> I get build errors with the code above.

Add `installShellFiles` to nativeBuildInputs.

> Why do we need this? I built the original app from source and also downloaded the pre-built binary and neither include shell completion.

https://github.com/cloudquery/cloudquery/blob/2f78b2b9d5c1b5438332443bbe6d4710c94f8a49/cli/.goreleaser.yaml#L96-L102
