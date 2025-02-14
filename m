From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 14:57:54 +0000
Message-ID: <380691.rc1956282425@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r2618027924@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r2618027924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1956282425
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,177 @@
> [...]
> +    )
> +    branch: str | None
> +    alias: str | None
> +
> +    @property
> +    @t.override
> +    def id(self) -> str:
> +        id = self.alias or self.repo.name  # noqa: A001

```suggestion
        """Generate a unique identifier for the plugin.

        Returns:
            String identifier based on alias or repository name
        """
        id = self.alias or self.repo.name  # noqa: A001
```
