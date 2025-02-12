From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 12 Feb 2025 22:08:47 +0000
Message-ID: <380691.rc1953470563@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1953470563
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,177 @@
> [...]
> +            )
> +
> +        inp = (
> +            input.removeprefix("https://github.com/")
> +            .removesuffix(".git")
> +            .removesuffix("/")
> +        )
> +        owner, name = inp.split("/")

```suggestion
        input = (
            input.removeprefix("https://github.com/")
            .removesuffix(".git")
            .removesuffix("/")
        )
        owner, name = input.split("/")
```
