From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dictd: treat SIGTERM exit status as success
Date: Sat, 29 Jun 2024 11:41:32 +0000
Message-ID: <323020.rc1659774190@nixpkgs.nixlore.dev>
In-Reply-To: <323020.rc1659645600@nixpkgs.nixlore.dev>
References: <323020@nixpkgs.nixlore.dev> <323020.rc1659645600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323020#discussion_r1659774190
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dictd.nix b/nixos/modules/services/misc/dictd.nix
> @@ -62,6 +62,9 @@ in
>        description = "DICT.org Dictionary Server";
>        wantedBy = [ "multi-user.target" ];
>        environment = { LOCALE_ARCHIVE = "/run/current-system/sw/lib/locale/locale-archive"; };
> +      # Work around the fact that dictd doesn't handle SIGTERM; it exits with

Ok. Thanks for the info. Comment updated.
