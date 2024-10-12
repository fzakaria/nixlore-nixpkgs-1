From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix darwin to linux cross-compilation
Date: Sat, 12 Oct 2024 16:45:12 +0000
Message-ID: <348010.rc1797730432@nixpkgs.nixlore.dev>
In-Reply-To: <348010.patch.d5bb00455800@nixpkgs.nixlore.dev>
References: <348010@nixpkgs.nixlore.dev> <348010.patch.d5bb00455800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348010#discussion_r1797730432
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deterministic-uname/default.nix b/pkgs/build-support/deterministic-uname/default.nix
> @@ -31,7 +31,7 @@ substituteAll {
>      then "GNU/Linux"
>      else if forPlatform.isDarwin
>      then "Darwin" # darwin isn't in host-os.m4 so where does this come from?
> -    else if stdenv.buildPlatform.isFreeBSD
> +    else if forPlatform.isFreeBSD

This was also set incorrectly due to a bad merge when `forPlatform` was first introduced.
