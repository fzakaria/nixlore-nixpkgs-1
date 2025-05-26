From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: mark i686-linux cross builds as broken
Date: Mon, 26 May 2025 08:02:04 +0000
Message-ID: <410945.rc2106783803@nixpkgs.nixlore.dev>
In-Reply-To: <410945.patch.31395c766ea3@nixpkgs.nixlore.dev>
References: <410945@nixpkgs.nixlore.dev> <410945.patch.31395c766ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410945#discussion_r2106783803
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
> @@ -274,6 +274,9 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.lgpl21Plus;
>      inherit maintainers teams;
>      platforms = platforms.unix;
> +    # Gets stuck in functional-tests in cross-trunk jobset and doesn't timeout
> +    # https://hydra.nixos.org/build/298175022

```suggestion
    # https://hydra.nixos.org/build/298175022
    # probably https://github.com/NixOS/nix/issues/13042
```
