From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Wed, 04 Dec 2024 07:41:34 +0000
Message-ID: <357718.rc1868862365@nixpkgs.nixlore.dev>
In-Reply-To: <357718.rc1867545315@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.rc1867545315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1868862365
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  doCheck = false;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/cloudquery/cloudquery/cli/cmd.Version=${version}"
> +  ];
> +

I couldn't get this to work either. There exists a  `cli/go.mod` file, but no `cli/cmd/go.mod`. I assume in order to only build the `cli/cmd` go files, there needs to be a `cli/cmd/go.mod` but I'm not too familliar with golang.

Not that related, but in their CI they also run `go build .` inside `cli`: https://github.com/cloudquery/cloudquery/blob/main/.github/workflows/cli.yml#L50
