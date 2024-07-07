From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mini-treewide: use melpabuild in some Elisp packages
Date: Sun, 07 Jul 2024 13:37:58 +0000
Message-ID: <325168.rc1667696540@nixpkgs.nixlore.dev>
In-Reply-To: <325168.patch.92b5736994c4@nixpkgs.nixlore.dev>
References: <325168@nixpkgs.nixlore.dev> <325168.patch.92b5736994c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325168#discussion_r1667696540
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix
> @@ -1,55 +1,36 @@
> [...]
> -    pushd "$tmpdir"
> -    commit=$(git show -s --pretty='format:%H')
> -    # Based on: https://github.com/melpa/melpa/blob/2d8716906a0c9e18d6c979d8450bf1d15dd785eb/package-build/package-build.el#L523-L533
> -    version=$(TZ=UTC git show -s --pretty='format:%cd' --date='format-local:%Y%m%d.%H%M' | sed 's|\.0*|.|')
> -    popd
> -    update-source-version emacsPackages.acm-terminal $version --rev="$commit"
> -  '';
> +  passthru.updateScript = unstableGitUpdater { };

```suggestion
  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
```
