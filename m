From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] payme: fix version number string
Date: Wed, 20 Mar 2024 15:46:07 +0000
Message-ID: <297480.rc1532337421@nixpkgs.nixlore.dev>
In-Reply-To: <297480.patch.39b733e65229@nixpkgs.nixlore.dev>
References: <297480@nixpkgs.nixlore.dev> <297480.patch.39b733e65229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297480#discussion_r1532337421
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/payme/package.nix b/pkgs/by-name/pa/payme/package.nix
> @@ -13,6 +13,13 @@ buildGoModule rec {
>  
>    vendorHash = null;
>  
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.gitRefName=v${version}"
> +    "-X main.gitCommit=416d53e3f518898a0411889a5af08e8d9858e70e"

I'm not sure if hard coding the commit here is a great idea.
This is probably pretty easy to overlook and probably (i'm not sure on that?) can't get updated by r-ryantm
