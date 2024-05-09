From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Thu, 09 May 2024 23:41:09 +0000
Message-ID: <309937.rc1596101757@nixpkgs.nixlore.dev>
In-Reply-To: <309937.patch.73616685c5cc@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev> <309937.patch.73616685c5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#discussion_r1596101757
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brickstore/package.nix b/pkgs/by-name/br/brickstore/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    echo "#########################"
> +    echo "#########################"
> +    echo "#########################"
> +    echo "#########################"
> +    echo "#########################"
> +    echo "#########################"
> +    echo "#########################"
> +    sed -i '/^)$/d' cmake/BuildQCoro.cmake

```suggestion
  preConfigure = ''
    # deletes line https://github.com/rgriebl/brickstore/blob/1e62a8bdf7da848a0033b8647d3711d95a3afd8d/cmake/BuildQCoro.cmake#L21
    # This isn't good but not sure how to do it via substituteInPlace
    sed -i '/^)$/d' cmake/BuildQCoro.cmake
```

Make a new commit with the changes and squash it using `git rebase -i HEAD~2`.
