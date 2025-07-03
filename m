From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] noseyparker: add shell completions and manpages
Date: Thu, 03 Jul 2025 11:46:58 +0000
Message-ID: <422012.rc2182581233@nixpkgs.nixlore.dev>
In-Reply-To: <422012.rc2182551619@nixpkgs.nixlore.dev>
References: <422012@nixpkgs.nixlore.dev> <422012.rc2182551619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422012#discussion_r2182581233
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noseyparker/package.nix b/pkgs/by-name/no/noseyparker/package.nix
> @@ -38,11 +41,15 @@ rustPlatform.buildRustPackage rec {
>      "--skip=github::github_repos_list_user_jsonl_format"
>      "--skip=github::github_repos_list_user_repo_filter"
>      "--skip=scan::appmaker::scan_workflow_from_git_url"
> +
> +    # This caused a flaky result. See https://github.com/NixOS/nixpkgs/pull/422012#issuecomment-3031728181
> +    "--skip=scan::git_url::git_binary_missing"

Same file has `https_nonexistent` test. https://github.com/praetorian-inc/noseyparker/blob/1e9e4141c01a27850f203ab4b9457ab7415d7872/crates/noseyparker-cli/tests/scan/git_url/mod.rs#L4C4-L12
Even if we also skip it, we should keep `git` input for `scan::basic::scan_git_emptyrepo`.

https://github.com/praetorian-inc/noseyparker/blob/1e9e4141c01a27850f203ab4b9457ab7415d7872/crates/noseyparker-cli/tests/scan/basic/mod.rs#L117-L127

After removed git input:

```
       > failures:
       >     scan::basic::scan_git_emptyrepo
       >     scan::git_url::https_nonexistent
```

I don't have confidence in removing these tests right now, since they're currently passing. Also, I think there's a high chance that upstream will add more tests using Git in the future.
