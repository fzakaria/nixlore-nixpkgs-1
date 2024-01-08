From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Mon, 08 Jan 2024 21:24:16 +0000
Message-ID: <278498.c1881844265@nixpkgs.nixlore.dev>
In-Reply-To: <278498@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#issuecomment-1881844265
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm still questioning about the determinism of the `<repositories>` section, it does not seem like it is, since it only contains `id` and `url`
>
> As long as all dependencies the project depends on are appropriately pinned to a `<version>`, then the `<repositories>` should be fine. If those remotes deliver different contents for the same package release at different times then… I'm not sure what else you could do about that, aside from reuploading fixed versions somewhere else.
>
> > Also, is there anything else to patch concerning the non-determinism?
>
> Nothing further for determinism of the dependency fetching AFAICT. Looking at one of the fixes from the issue, I think
>
> ```nix
>   # fix jar timestamps for reproducibility
>   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
> ```
>
> would also help with making sure that the resulting jar passes a rebuild test with `nix-build -A bytecode-viewer --check`.

What should be the name of the .patch file and the name of the related commit?
