From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrpc: 3.4.0 -> 3.5.0; add systemd user service
Date: Mon, 28 Oct 2024 07:08:37 +0000
Message-ID: <351774.rc1818476070@nixpkgs.nixlore.dev>
In-Reply-To: <351774.rc1818457772@nixpkgs.nixlore.dev>
References: <351774@nixpkgs.nixlore.dev> <351774.rc1818457772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351774#discussion_r1818476070
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrpc/package.nix b/pkgs/by-name/ar/arrpc/package.nix
> @@ -1,31 +1,39 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "OpenAsar";
>      repo = "arrpc";
> -    # Release commits are not tagged
> -    # release: 3.4.0
> -    rev = "cca93db585dedf8acc1423f5e2db215de95c4c3b";
> -    hash = "sha256-SeegrCgbjfVxG/9xfOcdfbVdDssZOhjBRnDipu6L7Wg=";
> +    rev = version;

`refs/tags/...` is the "correct" way to refer to tags in sources from GitHub.


The only place I've seen it mentioned in is [fetchgit reference](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/fetchers.chapter.md#fetchgit-fetchgit) but you will find that `refs/tags/...` is the encouraged format in most new PRs.
