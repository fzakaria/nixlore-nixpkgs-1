From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kryptor: .NET 6 -> 8
Date: Mon, 09 Dec 2024 22:44:36 +0000
Message-ID: <363629.rc1876867583@nixpkgs.nixlore.dev>
In-Reply-To: <363629.patch.e7b93f44dcf6@nixpkgs.nixlore.dev>
References: <363629@nixpkgs.nixlore.dev> <363629.patch.e7b93f44dcf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363629#discussion_r1876867583
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
> @@ -11,25 +13,35 @@ buildDotnetModule rec {
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru = {
> +    updateScript = ./update.sh;
> +  };
>  
>    meta = {
>      changelog = "https://github.com/samuel-lucas6/Kryptor/releases/tag/v${version}";

@getchoo I also wanted to try this as you suggested in https://github.com/NixOS/nixpkgs/pull/362757#discussion_r1874576247, but `src` doesn't have a `tag` attribute and will cause an eval failure. I assume this is an oversight in the recent implementation
```suggestion
    changelog = "https://github.com/samuel-lucas6/Kryptor/releases/tag/${src.tag}";
```
