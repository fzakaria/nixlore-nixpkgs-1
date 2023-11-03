From: "adtya" <adtya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zs: init at 0.4.1
Date: Fri, 03 Nov 2023 18:19:44 +0000
Message-ID: <265245.rc1382076561@nixpkgs.nixlore.dev>
In-Reply-To: <265245.rc1382039794@nixpkgs.nixlore.dev>
References: <265245@nixpkgs.nixlore.dev> <265245.rc1382039794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265245#discussion_r1382076561
X-GitHub-Login: adtya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zs/package.nix b/pkgs/by-name/zs/zs/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "-X=main.Version=${version}"
> +    "-X=main.Commit=${src.rev}"
> +    "-X=main.Build=1970-01-01T00:00:00+00:00"
> +  ];
> +
> +  nativeBuildInputs = [installShellFiles];
> +
> +  postCheck = ''

I've referred to another go package to understand how it's done.

According to the nixpkgs docs, `The check phase checks whether the package was built correctly by running its test suite` so I think it makes sense to run `go test` inside checkPhase. I'll update the PR
