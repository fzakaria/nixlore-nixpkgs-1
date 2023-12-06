From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treecat: init at 1.0.2-unstable-2023-11-28
Date: Wed, 06 Dec 2023 11:26:08 +0000
Message-ID: <271013.rc1417134874@nixpkgs.nixlore.dev>
In-Reply-To: <271013.rc1416544024@nixpkgs.nixlore.dev>
References: <271013@nixpkgs.nixlore.dev> <271013.rc1416544024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271013#discussion_r1417134874
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treecat/package.nix b/pkgs/by-name/tr/treecat/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      owner = "~sircmpwn";
> +      repo = "hare";
> +      rev = "d94f355481a320fb2aec13ef62cb3bfe2416f5e4";
> +      hash = "sha256-Mpl3VO4xvLCKHeYr/FPuS6jl8CkyeqDz18mQ6Zv05oc=";
> +    };
> +    # checkPhase needs the tzdata file added on the aforementioned PR.
> +    doCheck = false;
> +  })).override { harec = harec'; };

I've tested this PR with [#271476](https://github.com/NixOS/nixpkgs/pull/271476) rebased onto it, and `treecat` builds without the need of overriding `hare` or `harec`.

Because of that, I was thinking of making this PR a draft until [#271476](https://github.com/NixOS/nixpkgs/pull/271476) is merged. But how would it be the workflow of using `staging` or `staging-next` in this case? The only time I've ever user any of them was when a PR caused massive rebuilds --- *e. g.*, [#265124](https://github.com/NixOS/nixpkgs/pull/265124).
