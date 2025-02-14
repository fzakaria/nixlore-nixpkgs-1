From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 14:58:06 +0000
Message-ID: <380691.rc1956282683@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r2618027924@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r2618027924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1956282683
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,177 @@
> [...]
> +    @t.override
> +    def id(self) -> str:
> +        id = self.alias or self.repo.name  # noqa: A001
> +        return id.strip().replace(".", "-")
> +
> +    @t.override
> +    async def fetch(self) -> Entry[t.Any]:
> +        logger.debug(f"Fetching from GitHub {self.repo.owner}/{self.repo.name}")

```suggestion
        """Fetch plugin information from GitHub.

        Uses GitHub GraphQL API if GITHUB_TOKEN is available, falls back to REST API.
        Handles branch specification and repository prefetching.

        Returns:
            VimEntry containing fetched repository and prefetch information
        """
        logger.debug(f"Fetching from GitHub {self.repo.owner}/{self.repo.name}")
```
