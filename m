From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikiman: package sources
Date: Thu, 05 Jun 2025 22:10:35 +0000
Message-ID: <414346.rc2130622591@nixpkgs.nixlore.dev>
In-Reply-To: <414346.patch.aa9a75dda6cb@nixpkgs.nixlore.dev>
References: <414346@nixpkgs.nixlore.dev> <414346.patch.aa9a75dda6cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414346#discussion_r2130622591
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14552,6 +14552,8 @@ with pkgs;
>      electron = electron_34;
>    };
>  
> +  wikiman-sources = wikiman.sources;

Is this `-` -> `.` alias really needed? Or in order to make hydra build it? I guess hydra fetching the sources only really makes sense to me if the default `sources` isnt't empty...

But then again, building `wikiman.override { sources = lib.attrValues wikiman.sources; }` shouldn't even take that long on anyone's machine compared to fetching it from cache, no?

Edit: it did take 5 minutes yeah...

Edit 2: they are pretty huge anyways
```
/nix/store/ah29hnvd82bbrifxx9d12yhajpl454gm-wikiman-source-freebsd-docs-2.14.1   213.1 MiB
/nix/store/m3nzhz7h9yinvisar9mxiw9ka04jfw2s-wikiman-source-arch-wiki-2.14.1      170.6 MiB
/nix/store/qy850zym5slxd19pvvmc7vpj7cmgv1an-wikiman-source-gentoo-wiki-2.14.1    109.9 MiB
/nix/store/fga1qhj8vr51idf6n4n5436yabsyvg02-wikiman-source-tldr-pages-2.14.1      20.6 MiB
/nix/store/rl8xcs5h24ajzzyrgpxg81kq5506k10g-wikiman-source-devdocs-2.14.1          2.1 GiB
```
