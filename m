From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.sympa: remove `with lib;`
Date: Wed, 28 Aug 2024 22:14:34 +0000
Message-ID: <337757.rc1735346372@nixpkgs.nixlore.dev>
In-Reply-To: <337757.rc1735337377@nixpkgs.nixlore.dev>
References: <337757@nixpkgs.nixlore.dev> <337757.rc1735337377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337757#discussion_r1735346372
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -416,14 +413,14 @@ in
> [...]
>      ]
> -    ++ (flip concatMap fqdns (fqdn: [
> +    ++ (lib.flip lib.concatMap fqdns (fqdn: [
>        "d  ${dataDir}/etc/${fqdn}       0700 ${user} ${group} - -"
>        "d  ${dataDir}/list_data/${fqdn} 0700 ${user} ${group} - -"
>      ]))
> -    #++ (flip mapAttrsToList enabledFiles (k: v:
> +    #++ (lib.flip lib.mapAttrsToList enabledFiles (k: v:

surely i could leave it out, but i always changed the comments as well (in the first part even a markdown example)
