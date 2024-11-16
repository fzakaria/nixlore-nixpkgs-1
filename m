From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Sat, 16 Nov 2024 18:11:23 +0000
Message-ID: <355087.rc1845168746@nixpkgs.nixlore.dev>
In-Reply-To: <355087.patch.84af416af626@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.patch.84af416af626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1845168746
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

I'm not sure about this anymore, using the setup service's runtime dir feels like spooky action at a distance and less declarative since the dir is not actually used by that service.
