From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsnet-serve: init at 1.3.2
Date: Wed, 02 Jul 2025 19:55:54 +0000
Message-ID: <421056.rc2180864716@nixpkgs.nixlore.dev>
In-Reply-To: <421056.patch.578ed1916be7@nixpkgs.nixlore.dev>
References: <421056@nixpkgs.nixlore.dev> <421056.patch.578ed1916be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421056#discussion_r2180864716
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsnet-serve/package.nix b/pkgs/by-name/ts/tsnet-serve/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-4kFh2Gh3XQOVHzZJCvGNE2eacvBGuhiCw+7Rid/fIT4=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd $out
> +      date --utc --date="@$(git show --format='%ct' HEAD --quiet)" +'%Y-%m-%dT%H:%M:%SZ' > ldflags_buildDate
> +      find -name .git -print0 | xargs -0 rm -rf
> +    '';

```suggestion
    hash = "";
    leaveDotGit = true;
    nativeBuildInputs = [ gitMinimal ];
    postFetch = ''
      git -C $out show --format='%h' HEAD --quiet > $out/ldflags_revision
      date --utc --date="@$(git -C $out show --format='%ct' HEAD --quiet)" +'%Y-%m-%dT%H:%M:%SZ' > $out/ldflags_buildDate
      rm -rf $out/.git
    '';
```
1. Regenerate hash, cuz the source has changed.
2. The source needs Git in its own `nativeBuildInputs` to use in `postFetch`.
3. `gitMinimal` is a preferable choice in Nixpkgs.
4. And instead of moving to $out you can directly operate with Git (`git -C DIR` runs Git command in DIR) and modify files there.
