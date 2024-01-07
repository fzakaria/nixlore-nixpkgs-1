From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-bg: init at unstable-2023-10-10
Date: Sun, 07 Jan 2024 19:19:41 +0000
Message-ID: <266687.rc1444058421@nixpkgs.nixlore.dev>
In-Reply-To: <266687.patch.f29149f56377@nixpkgs.nixlore.dev>
References: <266687@nixpkgs.nixlore.dev> <266687.patch.f29149f56377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266687#discussion_r1444058421
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pop-os/cosmic-bg";
> +    description = "Applies Background for the COSMIC Desktop Environment";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ nyanbinary ];
> +    platforms = platforms.linux;
> +  };

```
nix-repl> lib.getExe cosmic-bg
trace: warning: getExe: Package cosmic-bg-unstable-2023-10-10 does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away.
```

```suggestion
    mainProgram = "cosmic-bg";
  };
```
