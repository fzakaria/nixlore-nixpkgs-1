From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] noseyparker: add shell completions and manpages
Date: Thu, 03 Jul 2025 12:03:05 +0000
Message-ID: <422012.rc2182612640@nixpkgs.nixlore.dev>
In-Reply-To: <422012.rc2182551619@nixpkgs.nixlore.dev>
References: <422012@nixpkgs.nixlore.dev> <422012.rc2182551619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422012#discussion_r2182612640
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

Yes, that was intentional. Based on the result in that comment, I think omitting these tests will be a better approach for now: 
https://github.com/NixOS/nixpkgs/pull/422012#issuecomment-3031728181.
