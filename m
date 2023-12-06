From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treecat: init at 1.0.2-unstable-2023-11-28
Date: Wed, 06 Dec 2023 23:35:15 +0000
Message-ID: <271013.rc1418113490@nixpkgs.nixlore.dev>
In-Reply-To: <271013.rc1416544024@nixpkgs.nixlore.dev>
References: <271013@nixpkgs.nixlore.dev> <271013.rc1416544024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271013#discussion_r1418113490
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

> > is merged onto master (it's already merged on staging)
> 
> I assumed it was merged onto staging. Sometimes PR that depends on functionality currently in staging target staging to become a part of the staging->master merge

I can see the confusion: What was actually merged onto `staging` --- and later on `staging-next` was the [`tzdata` PR](https://github.com/NixOS/nixpkgs/pull/265124). But I could have set the [`hare`'s PR](https://github.com/NixOS/nixpkgs/pull/271476) base branch as `staging-next`, right?

Actually, since it is still possible to change the base branch on the latter, would it be a good idea to change it to `staging-next`? The only reason [#271476](https://github.com/NixOS/nixpkgs/pull/271476) is a draft is because it is waiting for [#265124](https://github.com/NixOS/nixpkgs/pull/265124) to be merged onto `master`.
