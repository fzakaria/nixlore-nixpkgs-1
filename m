From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Sun, 18 Aug 2024 19:31:35 +0000
Message-ID: <332752.rc1721043286@nixpkgs.nixlore.dev>
In-Reply-To: <332752.rc1716023531@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.rc1716023531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1721043286
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea/package.nix b/pkgs/by-name/gi/gitea/package.nix
> @@ -88,7 +88,7 @@ in buildGoModule rec {
>    '';
>  
>    passthru = {
> -    data-compressed = lib.warn "gitea.passthru.data-compressed is deprecated. Use \"compressDrvWeb gitea.data\"." (compressDrvWeb gitea.data);
> +    data-compressed = lib.warn "gitea.passthru.data-compressed is deprecated. Use \"compressDrvWeb gitea.data\"." (compressDrvWeb gitea.data { });

That's because of `lndir`. Now I realized why I didn't use it. I will update `compressDrv` soon to not use `lndir`.

The culprit is here: `-compressed` is the derivation being built. `public` should be a directory (so `compressDrv` can write files there), but is instead a symlink:

```
$ ls -lh /nix/store/yvsl8qm4y4c0xhfjq530ngnw1b54wj85-gitea-1.22.1-compressed/public
lrwxrwxrwx 1 nixbld1 nixbld 72 Aug 18 22:28 /nix/store/yvsl8qm4y4c0xhfjq530ngnw1b54wj85-gitea-1.22.1-compressed/public -> /nix/store/6yiik4x5r8midqp8shvc3pfvpac9bj6a-gitea-frontend-1.22.1/public
```
