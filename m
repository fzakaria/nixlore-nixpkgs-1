From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Sat, 16 Nov 2024 20:57:21 +0000
Message-ID: <355087.rc1845238164@nixpkgs.nixlore.dev>
In-Reply-To: <355087.rc1845168746@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.rc1845168746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1845238164
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -974,12 +969,6 @@ in {
>  
>        users.groups.acme = {};
>  
> -      # for lock files, still use tmpfiles as they should better reside in /run
> -      systemd.tmpfiles.rules = [
> -        "d ${lockdir} 0700 ${user} - - -"
> -        "Z ${lockdir} 0700 ${user} - - -"
> -      ];

Spooky because the relation is unclear between where the dir is created and where it's used, especially without the variable reference.

As [discussed on matrix](https://matrix.to/#/!MthpOIxqJhTgrMNxDS:nixos.org/$7o9seC_S3S8etPo_mkx3tRxZfr3g8fnWHjHNrEeSdlI), tmpfiles is actually not ordered before the other services so this prevents a race.
Fine by me as is :)
