From: "cimm" <cimm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] payme: fix version number string
Date: Wed, 20 Mar 2024 16:15:45 +0000
Message-ID: <297480.rc1532393692@nixpkgs.nixlore.dev>
In-Reply-To: <297480.rc1532337421@nixpkgs.nixlore.dev>
References: <297480@nixpkgs.nixlore.dev> <297480.rc1532337421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297480#discussion_r1532393692
X-GitHub-Login: cimm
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

Thanks for the feedback, I moved the commit to a variable in f4f5a30a080f286ac8877112169a895f4b69fb41, is there a better option?
