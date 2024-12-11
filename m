From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Wed, 11 Dec 2024 15:07:18 +0000
Message-ID: <361461.rc1880375346@nixpkgs.nixlore.dev>
In-Reply-To: <361461.rc1880336356@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev> <361461.rc1880336356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#discussion_r1880375346
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -6,6 +6,8 @@
>  
>  - The default PHP version has been updated to 8.3.
>  
> +- `bcachefs` is now enabled in the installation media with a suitable kernel.

I think we can see 25.05 releases with 6.12 as the default, and hopefully bcachefs module can drop its version override. In that case we just go back to the version check (>=6.7) so `a suitable kernel` will be more appropriate.

But then it turned out currently it is quite difficult to check if the `config.boot.kernelPackages` is actually `pkgs.linuxPackages_latest`, so this PR is no longer the one-liner I was expecting. Might be better to actually wait for those blockages to be fixed first before continuing.
