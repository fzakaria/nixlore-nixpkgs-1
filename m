From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syzkaller: init at 0-unstable-2024-01-09
Date: Fri, 10 Jan 2025 21:39:40 +0000
Message-ID: <372671.rc1911457999@nixpkgs.nixlore.dev>
In-Reply-To: <372671.patch.32b0c77a7e67@nixpkgs.nixlore.dev>
References: <372671@nixpkgs.nixlore.dev> <372671.patch.32b0c77a7e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372671#discussion_r1911457999
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syzkaller/package.nix b/pkgs/by-name/sy/syzkaller/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-fail '$(shell git rev-parse HEAD)' '${finalAttrs.src.rev}' \
> +      --replace-fail '$(shell git diff --shortstat)' "" \
> +      --replace-fail '$(shell git log -n 1 --format="%cd" --date=format:%Y%m%d-%H%M%S)' '${dateString}' \
> +      --replace-fail './bin' "$out/bin"
> +  '';

I found a neat way to extract the date from the version in:

https://github.com/NixOS/nixpkgs/blob/698aee90fa874007de818252fcfbc05328ec29cb/pkgs/by-name/se/searxng/package.nix#L26-L28

This is nice because now the `dateString` in the `postPatch` phase only depends on `finalAttrs.version`, which can be overridden by the user:

```suggestion
  postPatch =
    let
      # commit date + dummy time
      dateString = "${commitDate}-133700";
      commitDate = lib.concatStringsSep "" (
        builtins.tail (lib.splitString "-" (lib.removePrefix "0-" finalAttrs.version))
      );
    in
    ''
      substituteInPlace Makefile \
        --replace-fail '$(shell git rev-parse HEAD)' '${finalAttrs.src.rev}' \
        --replace-fail '$(shell git diff --shortstat)' "" \
        --replace-fail '$(shell git log -n 1 --format="%cd" --date=format:%Y%m%d-%H%M%S)' '${dateString}' \
        --replace-fail './bin' "$out/bin"
    '';
```

Whereas if we continue using the `let in` block, even if the user overrides the version, he still needs to create `dateString` and also override the `postPatch`.
