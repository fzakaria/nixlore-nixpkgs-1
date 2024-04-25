From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Thu, 25 Apr 2024 23:24:35 +0000
Message-ID: <306767.rc1580245402@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1580245402
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd/package.nix b/pkgs/by-name/pd/pd/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    pkg-config
> +    python3
> +  ];
> +
> +  # the project uses git to retrieve version informations but our fetcher deletes the .git
> +  # so we replace the commands with the correct data directly
> +  postPatch = ''
> +    sed -i 's/git rev-parse --short HEAD/echo ${shortrev}/' Makefile.port

```suggestion
    sed -i 's/git rev-parse --short HEAD/echo ${lib.substring 0 9 src.rev}/' Makefile.port
```
