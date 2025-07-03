From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-tui: 1.1.6 -> 1.2.0
Date: Thu, 03 Jul 2025 17:35:42 +0000
Message-ID: <422155.rc2183360870@nixpkgs.nixlore.dev>
In-Reply-To: <422155.patch.3ed3dc16466e@nixpkgs.nixlore.dev>
References: <422155@nixpkgs.nixlore.dev> <422155.patch.3ed3dc16466e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422155#discussion_r2183360870
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s-/s-tui/package.nix b/pkgs/by-name/s-/s-tui/package.nix
> @@ -2,26 +2,34 @@
> [...]
> -    psutil
> -  ];
> +  propagatedBuildInputs =
> +    with python3Packages;
> +    [
> +      urwid
> +      psutil
> +    ]

```suggestion
  propagatedBuildInputs =
    [
      python3Packages.urwid
      python3Packages.psutil
      stress
    ];
```


you could directly reference urwid and psutil then we don't need two lists
