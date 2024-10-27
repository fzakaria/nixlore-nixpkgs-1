From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flent: fix build
Date: Sun, 27 Oct 2024 09:45:40 +0000
Message-ID: <351169.rc1818025154@nixpkgs.nixlore.dev>
In-Reply-To: <351169.patch.254ddffa98fe@nixpkgs.nixlore.dev>
References: <351169@nixpkgs.nixlore.dev> <351169.patch.254ddffa98fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351169#discussion_r1818025154
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flent/package.nix b/pkgs/by-name/fl/flent/package.nix
> @@ -1,55 +1,65 @@
> [...]
>      wrapQtApp test-runner --prefix PYTHONPATH : $PYTHONPATH
>      xvfb-run -s '-screen 0 800x600x24' ./test-runner
> +
> +    runHook postCheck
>    '';
> 
>    preFixup = ''
>      makeWrapperArgs+=("''${qtWrapperArgs[@]}")

```suggestion
    makeWrapperArgs+=(
      "''${qtWrapperArgs[@]}"
      --prefix PATH : ${lib.makeBinPath [ procps ]}
    )
```
