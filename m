From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Sat, 16 Nov 2024 20:19:03 +0000
Message-ID: <355087.rc1845232910@nixpkgs.nixlore.dev>
In-Reply-To: <355087.rc1845168746@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.rc1845168746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1845232910
X-GitHub-Login: m1cr0man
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

I don't see how it's spooky? We have no explicit dependency between tmpfiles setup and the creation of the lockdir. By using acme-setup.service's runtime directory, systemd will guarantee it exists and is writable when the service starts + subsequently when the renewals happen. It also guarantees automatic cleanup.

Generally, it is expected that /run/ directories map to RuntimeDirectory entries in systemd services.
