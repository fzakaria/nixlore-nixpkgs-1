From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hound: adopt, rework, cleanup
Date: Sun, 26 Nov 2023 08:21:29 +0000
Message-ID: <268983.rc1405352204@nixpkgs.nixlore.dev>
In-Reply-To: <268983.patch.c2332637aceb@nixpkgs.nixlore.dev>
References: <268983@nixpkgs.nixlore.dev> <268983.patch.c2332637aceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268983#discussion_r1405352204
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -288,7 +288,7 @@ in
>        telegraf = 256;
>        gitlab-runner = 257;
>        postgrey = 258;
> -      hound = 259;
> +      # hound = 259; # unused, removed 2023-11-21

For things like backup and restore, it's generally useful to have a stable UID between machines. Otherwise, use `DynamicUser = true` so that the UIDs fix themselves automatically.
