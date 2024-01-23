From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 1.29.0 -> 1.31.0
Date: Tue, 23 Jan 2024 09:14:10 +0000
Message-ID: <282456.rc1462954350@nixpkgs.nixlore.dev>
In-Reply-To: <282456.patch.d2095d1d6744@nixpkgs.nixlore.dev>
References: <282456@nixpkgs.nixlore.dev> <282456.patch.d2095d1d6744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282456#discussion_r1462954350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -1,63 +1,114 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-SM8dSDV+88QGMqoFkITop1PHh9EakdgiV4tkXCw9pjM=";
> +    sha256 = "sha256-06tVEduk3Y2VDsoOuI4nGjN8p+wGZT7wEU80nBSg+UU=";
>    };
>  
>    # Patch hard-coded paths and remove force library builds
> -  patches = [ ./crawl_purify.patch ];
> +  prePatch = ''

```suggestion
  postPatch = ''
```
We always want to apply patches first otherwise they might not longer apply
