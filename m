From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shiori: embed version in executable
Date: Tue, 26 Nov 2024 20:11:18 +0000
Message-ID: <359146.rc1859166165@nixpkgs.nixlore.dev>
In-Reply-To: <359146.patch.d4f3facaae0b@nixpkgs.nixlore.dev>
References: <359146@nixpkgs.nixlore.dev> <359146.patch.d4f3facaae0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359146#discussion_r1859166165
X-GitHub-Login: Pandapip1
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

```suggestion
    "-X main.version=\"${version} (nixpkgs)\""
```
It might even be worth reporting the nixpkgs commit, but I'm not sure how to fetch that. This helps in case anyone sends bug reports upstream that turn out to be nix-specific.
