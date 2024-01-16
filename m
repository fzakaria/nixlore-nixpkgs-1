From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Tue, 16 Jan 2024 19:14:50 +0000
Message-ID: <280039.rc1453892955@nixpkgs.nixlore.dev>
In-Reply-To: <280039.rc1452951603@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev> <280039.rc1452951603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#discussion_r1453892955
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir $out
> +    cp build/linux-x86_64/poptracker $out
> +    cp -r assets $out/assets

you might be able to patch it. grepping around the source i find.
```c
Assets::addSearchPath(os_pathcat(homePopTrackerPath, "assets"));
```
so can probably add a line somewhere in the source like:
```c
Assets::addSearchPath("@assets@");
```
then make a diff and copy it to the same directory as `package.nix` and name it `nix-assets.diff`

then in package.nix add the patch to the patches array using substituteAll. something like.
```nix
{ lib
, other stuff
, substituteAll
}:
[...]
  patches = [
    (substituteAll {
      src = ./nix-assets.diff;
      assets = "${placeholder "out"}/assets"; # maybe use share/assets
    })
  ];
```

and maybe that works

I did something similar in this PR: https://github.com/NixOS/nixpkgs/pull/276408/files
