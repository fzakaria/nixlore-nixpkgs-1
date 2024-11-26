From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shiori: embed version in executable
Date: Tue, 26 Nov 2024 21:20:22 +0000
Message-ID: <359146.rc1859239715@nixpkgs.nixlore.dev>
In-Reply-To: <359146.rc1859166165@nixpkgs.nixlore.dev>
References: <359146@nixpkgs.nixlore.dev> <359146.rc1859166165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359146#discussion_r1859239715
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiori/package.nix b/pkgs/by-name/sh/shiori/package.nix
> @@ -15,6 +15,11 @@ buildGoModule rec {
>      sha256 = "sha256-gMIpDiA5ncZ50WZ2Y57mScTEXzeObgZxP+nkWe+a8Eo=";
>    };
>  
> +  ldflags = [
> +    "-X main.version=${version}"

`ldflags` doesn't seem to like spaces, and I haven't seen other uses cases with them. I've settled for 

```
Shiori version 1.7.1 (build nixpkgs-v1.7.1) at unknown
```
