From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: add missing `meta.mainProgram`
Date: Mon, 25 Dec 2023 13:31:32 +0000
Message-ID: <276678.rc1436091488@nixpkgs.nixlore.dev>
In-Reply-To: <276678.patch.a2ed961c894c@nixpkgs.nixlore.dev>
References: <276678@nixpkgs.nixlore.dev> <276678.patch.a2ed961c894c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276678#discussion_r1436091488
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
> @@ -48,10 +48,12 @@ buildGoModule rec {
>      version = "v${version}";
>    };
>  
> -  meta = with lib; {
> +  meta = {
> +    changelog = "https://github.com/gohugoio/hugo/releases/tag/v${src.rev}";

```suggestion
    changelog = "https://github.com/gohugoio/hugo/releases/tag/v${version}";
```
`src.rev` is `"refs/tags/v${version}"`, so using it for the changelog will evaluate to `"https://github.com/gohugoio/hugo/releases/tag/vrefs/tags/v0.121.1"`.
