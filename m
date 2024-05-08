From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytermusic: init at 0.1.0
Date: Wed, 08 May 2024 01:23:19 +0000
Message-ID: <306630.rc1593268035@nixpkgs.nixlore.dev>
In-Reply-To: <306630.patch.64cfcd5f228d@nixpkgs.nixlore.dev>
References: <306630@nixpkgs.nixlore.dev> <306630.patch.64cfcd5f228d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306630#discussion_r1593268035
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytermusic/package.nix b/pkgs/by-name/yt/ytermusic/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "TUI based Youtube Music Player that aims to be as fast and simple as possible";
> +    homepage = "https://github.com/ccgauche/ytermusic";
> +    changelog = "https://github.com/ccgauche/ytermusic/releases/tag/${src.rev}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ codebam ];

```suggestion
  meta = {
    description = "TUI based Youtube Music Player that aims to be as fast and simple as possible";
    homepage = "https://github.com/ccgauche/ytermusic";
    changelog = "https://github.com/ccgauche/ytermusic/releases/tag/${src.rev}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ codebam ];
```

Using `with` is discouraged, you can read about it [here](https://nix.dev/guides/best-practices.html#with-scopes) and #292468
