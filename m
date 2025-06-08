From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_radicle-node:_1.1_=E2=86=92_1.2?=
Date: Sun, 08 Jun 2025 17:59:29 +0000
Message-ID: <413302.rc2134786715@nixpkgs.nixlore.dev>
In-Reply-To: <413302.patch.afa09e5e8525@nixpkgs.nixlore.dev>
References: <413302@nixpkgs.nixlore.dev> <413302.patch.afa09e5e8525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413302#discussion_r2134786715
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
> @@ -41,6 +42,10 @@ rustPlatform.buildRustPackage rec {
>    ];
>    nativeCheckInputs = [ git ];
> 
> +  preBuild = ''
> +    export GIT_HEAD=$(<$src/.git_head)
> +  '';

```suggestion
  preBuild = ''
    export GIT_HEAD=$(<$src/.git_head)
    export SOURCE_DATE_EPOCH=$(<$src/.git_time)
  '';
```
