From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 34
Date: Thu, 08 Aug 2024 05:55:05 +0000
Message-ID: <332505.rc1708685244@nixpkgs.nixlore.dev>
In-Reply-To: <332505.patch.57acdbdb666c@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev> <332505.patch.57acdbdb666c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505#discussion_r1708685244
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    # needed at build time. Use the `.git` directory to retrieve the
> +    # commit SHA, and remove the directory afterwards since it is not needed
> +    # after that.
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd "$out"
> +      git rev-parse HEAD | cut --characters=1-7 > $out/COMMIT
> +      find "$out" -name .git -print0 | xargs -0 rm -rf

Retrieving the `COMMIT` can be shortened as follows:
```suggestion
      git -C $"$out" rev-parse --short=7 HEAD > $out/COMMIT
      find "$out" -name .git -print0 | xargs -0 rm -rf
```

Out of curiosity: What is the motivation for `find … | xargs -0 rm…`, instead of simply `rm -rf "$out/.git"`?
