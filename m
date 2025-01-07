From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 07 Jan 2025 15:07:38 +0000
Message-ID: <371541.rc1905595879@nixpkgs.nixlore.dev>
In-Reply-To: <371541.patch.b236f1fbb60c@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.patch.b236f1fbb60c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1905595879
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fava/package.nix b/pkgs/by-name/fa/fava/package.nix
> @@ -1,17 +1,20 @@
> [...]
>    lib,
> -  python3Packages,
>    fetchPypi,
> +  python3Packages,
>  }:
>  
> +let
> +  isBeancount3 = python3Packages.beancount == python3Packages.beancount3;

Comparing derivations is prune to bugs so I prefer comparing with `lib.versions.major`
