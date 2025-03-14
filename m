From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Mar 2025 14:07:31 +0000
Message-ID: <380691.rc1995649280@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r2685663052@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r2685663052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1995649280
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,238 @@
> [...]
> +
> +    info: VimEntryInfo
> +    fetched: GHRepository
> +    nurl_result: nurl.NurlResult
> +
> +    @t.override
> +    def minify(self) -> VimMiniEntry:
> +        assert self.fetched.commit is not None, "This plugin was not prefetched!"

Should this assertion message say _which_ plugin wasn't prefetched?
