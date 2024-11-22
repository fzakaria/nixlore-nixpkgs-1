From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Fri, 22 Nov 2024 21:16:55 +0000
Message-ID: <355053.rc1854677654@nixpkgs.nixlore.dev>
In-Reply-To: <355053.patch.e9079eafd76a@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.patch.e9079eafd76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1854677654
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
> @@ -5,17 +5,25 @@
> [...]
>    testers,
>    yarn,
> +  berryVersion ? 4,
>  }:
>  
> +let
> +  version_4 = "4.5.1";
> +  version_3 = "3.8.6";

Can we add a comment noting to be very careful when this changes, preferably testing FODs?
