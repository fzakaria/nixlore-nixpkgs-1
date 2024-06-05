From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Wed, 05 Jun 2024 21:15:47 +0000
Message-ID: <306767.rc1628450350@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1628450350
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd/package.nix b/pkgs/by-name/pd/pd/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    python3
> +  ];
> +
> +  # the project uses git to retrieve version informations but our fetcher deletes the .git
> +  # so we replace the commands with the correct data directly
> +  postPatch = ''
> +    sed -i 's/git rev-parse --short HEAD/echo ${builtins.substring 0 9 src.rev}/' Makefile.port
> +    sed -i 's/git rev-parse --abbrev-ref HEAD/echo port/' Makefile.port

```suggestion
    substituteInPlace Makefile.port \
      --replace-fail 'git rev-parse --short HEAD' 'echo ${builtins.substring 0 9 src.rev}' \
      --replace-fail 'git rev-parse --abbrev-ref HEAD' 'echo port'
```
