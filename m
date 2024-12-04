From: "mrgiles" <mrgiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Wed, 04 Dec 2024 07:01:32 +0000
Message-ID: <357718.rc1868818856@nixpkgs.nixlore.dev>
In-Reply-To: <357718.rc1867545315@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.rc1867545315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1868818856
X-GitHub-Login: mrgiles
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

If you use `subPackages = [ "cmd" ]`, `nixpkgs-review` throws this error: 
`go: go.mod file not found in current directory or any parent directory`

The directory with the `go.mod` file is under `cloudquery/cli/` (that's why I use the `modRoot = "cli"` statement).
