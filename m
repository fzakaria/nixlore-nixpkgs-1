From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Tue, 22 Oct 2024 18:00:32 +0000
Message-ID: <350296.rc1811162978@nixpkgs.nixlore.dev>
In-Reply-To: <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev> <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#discussion_r1811162978
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/setbfree/default.nix b/pkgs/applications/audio/setbfree/default.nix
> @@ -36,10 +36,9 @@ stdenv.mkDerivation  rec {
> [...]
>    doInstallCheck = true;
>  
> -  installCheckPhase = ''(
> -    set -x
> -    test -e $out/bin/setBfreeUI
> -  )'';
> +  installCheckPhase = ''
> +    (set -x; test -e $out/bin/setBfreeUI)

Why not like in the other cases:

```suggestion
    (
      set -x
      test -e $out/bin/setBfreeUI
    )
```
