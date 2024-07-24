From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] nixos/gitlab: replace git package with bundled git
Date: Wed, 24 Jul 2024 20:45:54 +0000
Message-ID: <329631.rc1690402788@nixpkgs.nixlore.dev>
In-Reply-To: <329631.patch.a2890830af38@nixpkgs.nixlore.dev>
References: <329631@nixpkgs.nixlore.dev> <329631.patch.a2890830af38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329631#discussion_r1690402788
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -1124,7 +1125,7 @@ in {
>        }
>      ];
>  
> -    environment.systemPackages = [ pkgs.git gitlab-rake gitlab-rails cfg.packages.gitlab-shell ];
> +    environment.systemPackages = [ gitlab-rake gitlab-rails cfg.packages.gitlab-shell ];

```suggestion
    environment.systemPackages = [ pkgs.git gitlab-rake gitlab-rails cfg.packages.gitlab-shell ];
```

For stable I would keep `pkgs.git` around.
