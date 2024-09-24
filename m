From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package sm64coopdx
Date: Tue, 24 Sep 2024 22:58:34 +0000
Message-ID: <344305.rc1774188647@nixpkgs.nixlore.dev>
In-Reply-To: <344305.patch.6ddf796d4c6a@nixpkgs.nixlore.dev>
References: <344305@nixpkgs.nixlore.dev> <344305.patch.6ddf796d4c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344305#discussion_r1774188647
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/sm64coopdx/package.nix b/pkgs/by-name/sm/sm64coopdx/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    # coopdx always tries to load resources from the binary's directory, with no obvious way to change. Thus this small wrapper script to always run from the /share directory that has all the resources
> +    mkdir -p $out/bin
> +    (
> +      echo '#!${bash}/bin/bash'
> +      echo "cd $out/share/${pname}"
> +      echo 'exec ./${pname}-unwrapped "$@"'
> +    ) > $out/bin/${pname}
> +    chmod a+x $out/bin/${pname}

```suggestion
    # coopdx always tries to load resources from $PWD, with no obvious way to change.
    mkdir -p $out/bin
    makeWrapper $out/share/sm64coopdx/sm64coopdx-unwrapped $out/bin/sm64coopdx \
      --chdir $out/share/sm64coopdx
```

and then consider changing the share name from `share/sm64coopdx/sm64coopdx-unwrapped` to `share/sm64coopdx/sm64coopdx`: that should simplify the install logic above & since it's never going to end up on PATH i don't see much benefit of renaming it.
