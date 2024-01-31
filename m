From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 2.3.0 -> 2.4.0
Date: Wed, 31 Jan 2024 00:49:41 +0000
Message-ID: <284777.rc1472171999@nixpkgs.nixlore.dev>
In-Reply-To: <284777.patch.70e1c722cd3c@nixpkgs.nixlore.dev>
References: <284777@nixpkgs.nixlore.dev> <284777.patch.70e1c722cd3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284777#discussion_r1472171999
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
> @@ -31,8 +31,10 @@ buildGoModule rec {
>    '';
>  
>    postInstall = ''
> -    install -m 444 -D config/apx.json -t $out/share/apx/
> +    install -Dm444 config/apx.json -t $out/share/apx/
>      installManPage man/man1/*
> +    install -Dm444 README.md -t $out/share/docs/apx
> +    install -Dm444 COPYING.md $out/share/license/apx/LICENSE

```suggestion
    install -Dm444 COPYING.md $out/share/licenses/apx/LICENSE
```
