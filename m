From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] payme: fix version number string
Date: Thu, 21 Mar 2024 01:17:52 +0000
Message-ID: <297480.rc1533121768@nixpkgs.nixlore.dev>
In-Reply-To: <297480.rc1532337421@nixpkgs.nixlore.dev>
References: <297480@nixpkgs.nixlore.dev> <297480.rc1532337421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297480#discussion_r1533121768
X-GitHub-Login: AndersonTorres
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

Is this value useful somehow? 

If it isn't, then we can do as @SuperSandro2000 suggested and fill  it with zeros or with `deadfish` five times - `deadfishdeadfishdeadfishdeadfishdeadfish`.
Else, I need to re-read the manuals on how to write updater scripts...
