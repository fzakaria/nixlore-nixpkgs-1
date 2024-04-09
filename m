From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Tue, 09 Apr 2024 14:00:27 +0000
Message-ID: <302570.rc1557682854@nixpkgs.nixlore.dev>
In-Reply-To: <302570.rc1557574272@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev> <302570.rc1557574272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#discussion_r1557682854
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      jotta-cli = 327;

The header comment of this file says:

> We only add static uids and gids for services where it is not feasible to change uids/gids on service start, for example a service with a lot of files.

I interpreted "a service with a lot of files" as "a service that may handle a lot of files" (such as a file storage daemon), but maybe this means something completely different?

Also, I assumed that `DynamicUser` is not applicable since this is a user service, do you know if that is correct?
